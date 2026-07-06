From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ratpoison: 1.4.9 -> 1.4.10-beta
Date: Mon, 06 Jul 2026 08:24:01 +0000
Message-ID: <517628.rc3527392757@nixpkgs.nixlore.dev>
In-Reply-To: <517628.rc3512278882@nixpkgs.nixlore.dev>
References: <517628@nixpkgs.nixlore.dev> <517628.rc3512278882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517628#discussion_r3527392757
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6087,11 +6087,11 @@
> [...]
>      keys = [ { fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D"; } ];
>    };
> -  dariof4 = {
> -    name = "dariof4";
> -    email = "dazedtank@gmail.com";
> -    github = "dariof4";
> -    githubId = 9992814;
> +  danrobi11 = {

Hmm, now you add your entry twice. That won't work (also, the entries need to be sorted alphabetically).
