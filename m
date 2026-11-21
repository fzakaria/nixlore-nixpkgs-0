From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Sat, 21 Nov 2026 04:37:55 +0000
Message-ID: <591148.c7057382380@nixpkgs.nixlore.dev>
In-Reply-To: <591148@nixpkgs.nixlore.dev>
References: <591148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591148#issuecomment-7057382380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the cached build you must set services.paperless.tesseractLanguages to null. 

That error did not happen for me. Is it flaky and only happens sometimes?
