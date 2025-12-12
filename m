From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix inputDerivation in case of __structuredAttrs
Date: Fri, 12 Dec 2025 19:24:48 +0000
Message-ID: <469652.c3647845903@nixpkgs.nixlore.dev>
In-Reply-To: <469652@nixpkgs.nixlore.dev>
References: <469652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469652#issuecomment-3647845903
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tested this locally using `nix-build -A tests.stdenv`, and there were indeed problems with the tests. So I fixed those problems, and tested again. These tests catch it if we misspell or remove one of the `outputCheckAttrs`.

And they pass with this PR as it currently is.
