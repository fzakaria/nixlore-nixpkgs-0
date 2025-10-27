From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstfmt: drop
Date: Mon, 27 Oct 2025 14:13:29 +0000
Message-ID: <455686.rc2465849961@nixpkgs.nixlore.dev>
In-Reply-To: <455686.rc2465788446@nixpkgs.nixlore.dev>
References: <455686@nixpkgs.nixlore.dev> <455686.rc2465788446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455686#discussion_r2465849961
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2676,9 +2676,10 @@ mapAliases {
>    turbogit = throw "turbogit has been removed as it is unmaintained upstream and depends on an insecure version of libgit2"; # Added 2024-08-25
>    tvbrowser-bin = tvbrowser; # Added 2023-03-02
>    tvheadend = throw "tvheadend has been removed as it nobody was willing to maintain it and it was stuck on an unmaintained version that required FFmpeg 4. Please see https://github.com/NixOS/nixpkgs/pull/332259 if you are interested in maintaining a newer version"; # Added 2024-08-21
> -  typst-fmt = typstfmt; # Added 2023-07-15
> +  typst-fmt = throw "'typstfmt' has been removed due to lack of upstream maintenance, consider using 'typstyle' instead"; # Added 2025-10-26

It does not need to be defined before, because of lazy evaluation.
