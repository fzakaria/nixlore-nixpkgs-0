From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smg-grpc-servicer: init at 0.5.3
Date: Fri, 05 Jun 2026 22:51:52 +0000
Message-ID: <528443.rc3365792310@nixpkgs.nixlore.dev>
In-Reply-To: <528443.patch.c32084fc1df2@nixpkgs.nixlore.dev>
References: <528443@nixpkgs.nixlore.dev> <528443.patch.c32084fc1df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528443#discussion_r3365792310
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smg-grpc-servicer/default.nix b/pkgs/development/python-modules/smg-grpc-servicer/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "lightseekorg";
> +    repo = "smg";
> +    # https://github.com/lightseekorg/smg/actions/workflows/release-grpc.yml
> +    rev = "c5d7afd94c31fa0c0ae33d464a50bff349246869";

In such cases, we often end up using `fetchPypi` as it lets the update bot bump the package automatically. Have you considered it?
