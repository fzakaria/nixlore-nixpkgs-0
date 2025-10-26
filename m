From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grok-cli: init at 0.0.33
Date: Sun, 26 Oct 2025 07:10:34 +0000
Message-ID: <455196.rc2463228779@nixpkgs.nixlore.dev>
In-Reply-To: <455196.patch.4720d4de2590@nixpkgs.nixlore.dev>
References: <455196@nixpkgs.nixlore.dev> <455196.patch.4720d4de2590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455196#discussion_r2463228779
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15517,6 +15517,12 @@
>      githubId = 60079945;
>      keys = [ { fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56"; } ];
>    };
> +  madebydamo = {

Please read [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer)

>  make your change to maintainer-list.nix in a separate commit titled maintainers: add \<name>

the maintainer commit must come before the package commit
