From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage-bootvar: init at 1.0.1
Date: Tue, 18 Aug 2026 12:53:59 +0000
Message-ID: <553889.rc3804208883@nixpkgs.nixlore.dev>
In-Reply-To: <553889.patch.3a106f647206@nixpkgs.nixlore.dev>
References: <553889@nixpkgs.nixlore.dev> <553889.patch.3a106f647206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553889#discussion_r3804208883
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-bootvar/default.nix b/pkgs/development/ocaml-modules/mirage-bootvar/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  checkInputs = [ ounit2 ];
> +
> +  meta = {
> +    description = "Boot time arguments for MirageOS";
> +    homepage = "https://github.com/mirage/mirage-bootvar";
> +    changelog = "https://raw.githubusercontent.com/mirage/mirage-bootvar/v${finalAttrs.version}/CHANGES.md";
> +    license = lib.licenses.isc;
> +    maintainers = [ lib.maintainers.stepbrobd ];

Please add the ngi team.

Also, perhaps the previous maintainers of the unix and xen variants would like to be added here as well.
