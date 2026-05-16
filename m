From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lib.strings: small performance cleanups
Date: Sat, 16 May 2026 03:33:26 +0000
Message-ID: <519085.rc3251940757@nixpkgs.nixlore.dev>
In-Reply-To: <519085.rc3251831481@nixpkgs.nixlore.dev>
References: <519085@nixpkgs.nixlore.dev> <519085.rc3251831481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085#discussion_r3251940757
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -847,6 +847,9 @@ rec {
>    */
>    hasSuffix =
>      suffix:
> +    let

I somehow incorrectly convinced myself that we didn't compute the length for hasPrefix. Done.
