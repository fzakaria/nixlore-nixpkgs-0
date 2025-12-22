From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 19:29:46 +0000
Message-ID: <467286.rc2641001772@nixpkgs.nixlore.dev>
In-Reply-To: <467286.rc2639894224@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.rc2639894224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2641001772
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -374,141 +463,19 @@ in
>                      superuser = true;
>                      createrole = true;
>                      createdb = true;
> +                    connecion_limit = 5;
> +                    password = "SCRAM-SHA-256$4096:SZEJF5Si4QZ6l4fedrZZWQ==$6u3PWVcz+dts+NdpByPIjKa4CaSnoXGG3M2vpo76bVU=:WSZ0iGUCmVtKYVvNX0pFOp/60IgsdJ+90Y67Eun+QE0=";

I'm sorry if it came across the wrong way. To make this module easier to maintain, I thought it is just natural to seek the approval of an actual maintainer.

To me, it is still an open question whether the change should be pushed like that or whether this documentation needs to be extended or shortened.

I will probably also have to update the Wiki (and first make an account).
