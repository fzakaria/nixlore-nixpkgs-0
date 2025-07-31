From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Thu, 31 Jul 2025 15:58:09 +0000
Message-ID: <429882.c3140501883@nixpkgs.nixlore.dev>
In-Reply-To: <429882@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882#issuecomment-3140501883
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this might be unnecessary with https://github.com/NixOS/nixpkgs/pull/429880 .

I still think that eval-usage in remove-references-to looks sketchy though, so maybe this is worth pulling in regardless? Happy to be proven wrong if I'm missing something though.
