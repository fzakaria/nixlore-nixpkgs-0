From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 00:13:27 +0000
Message-ID: <532805.rc4558092032@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.f96b2585aed6@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.f96b2585aed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4558092032
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27482,6 +27476,12 @@
> [...]
>      keys = [ { fingerprint = "5F29 132D EFA8 5DA0 B598  5BF2 5941 754C 1CDE 33BB"; } ];
>    };
> +  thecodedkid = {
> +    email = "samuel.raumin@gmail.com";
> +    github = "TheCodedKid";
> +    githubId = 15819181;
> +    name = "Samuel";
> +  };

This needs to be in its own commit: `maintainers: add thecodedkid`
