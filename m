From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stanza: RCE via pickle deserialization in the lemmatizer
Date: Wed, 04 Nov 2026 08:42:25 +0000
Message-ID: <583085.c6626533589@nixpkgs.nixlore.dev>
In-Reply-To: <583085@nixpkgs.nixlore.dev>
References: <583085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583085#issuecomment-6626533589
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stanza's version [in nixos-26.05 is 1.12.2](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/development/python-modules/stanza/default.nix#L23), with [manual backports](https://github.com/NixOS/nixpkgs/commit/8d1d1f81a4106b558611c1231496e9516a64afba) to patch other CVEs.

https://github.com/stanfordnlp/stanza/security/advisories/GHSA-gh9r-c94j-cmp5 was introduced in 1.14.0 and we have the fixed version 1.15.1 in master/unstable, so there's nothing to do.
