From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Sun, 26 Jul 2026 13:38:13 +0000
Message-ID: <544993.rc3652609541@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.cad267360399@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.cad267360399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3652609541
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11427,6 +11427,13 @@
> [...]
>      name = "Hugo Lageneste";
>    };
> +  hugomartel = {
> +    email = "hugo.martel@ik.me";
> +    github = "HugoMartel";
> +    githubId = 56939649;
> +    name = "Hugo Martel";
> +    keys = [ { fingerprint = "460D E18E 12B5 5B5F 49AC  213A 12CB 9757 F51C 86A5"; } ];

This GPG key is on keys.openppg.org, but it isn't associated with any User IDs, which means I can't download it with GnuPG. Neither of your emails are on any OpenPGP keyservers so this isn't a keys.openpgp.org privacy thing.
