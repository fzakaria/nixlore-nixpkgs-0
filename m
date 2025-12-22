From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Mon, 22 Dec 2025 18:13:04 +0000
Message-ID: <467286.rc2640787612@nixpkgs.nixlore.dev>
In-Reply-To: <467286.rc2639894224@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev> <467286.rc2639894224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#discussion_r2640787612
X-GitHub-Login: wolfgangwalther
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

> Is that comment enough to get an approval?

I have not looked at it, but this seems like the entirely wrong incentive. You are not doing this "to get an approval". You are doing this to make Nixpkgs better and to make it easier to maintain in the future. For you, for us, for anyone who happens to come across this again.
