From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: install Darwin resources into Contents/Resources
Date: Wed, 07 Oct 2026 13:27:19 +0000
Message-ID: <566097.c6038946832@nixpkgs.nixlore.dev>
In-Reply-To: <566097@nixpkgs.nixlore.dev>
References: <566097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566097#issuecomment-6038946832
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `dontWrapQtApps = stdenv.hostPlatform.isDarwin;` should be added as in https://github.com/NixOS/nixpkgs/pull/571097?
