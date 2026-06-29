From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Mon, 29 Jun 2026 15:16:35 +0000
Message-ID: <450469.rc3492758796@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc3483312535@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc3483312535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r3492758796
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix

I saw the `finalAttrs.pname` pattern in a [handful of places](https://github.com/search?ref=opensearch&type=code&q=repo%3ANixOS%2Fnixpkgs%20passthru.tests%20finalAttrs.pname), but I guess it's more concise to just rewrite the name.
See [9822b4ff](https://github.com/NixOS/nixpkgs/compare/08a1749a..9822b4ff).
