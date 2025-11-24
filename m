From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.52 -> 0.5.0
Date: Mon, 24 Nov 2025 22:57:56 +0000
Message-ID: <462777.c3573065655@nixpkgs.nixlore.dev>
In-Reply-To: <462777@nixpkgs.nixlore.dev>
References: <462777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462777#issuecomment-3573065655
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mdbook` fails to build because the patch from https://github.com/NixOS/nixpkgs/pull/459172 wasn't removed. 

After removing the patch the `nix` manual then fails to build.
