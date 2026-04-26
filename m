From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lupa: build from source
Date: Sun, 26 Apr 2026 20:57:50 +0000
Message-ID: <513748.rc3144155859@nixpkgs.nixlore.dev>
In-Reply-To: <513748.patch.638f56df21de@nixpkgs.nixlore.dev>
References: <513748@nixpkgs.nixlore.dev> <513748.patch.638f56df21de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513748#discussion_r3144155859
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
> @@ -1,32 +1,53 @@
> [...]
> -  src = fetchPypi {
> -    inherit (finalAttrs) pname version;
> -    hash = "sha256-2AImQbnsjs8sXsvp9H5acOC4fEta6SG5LLAqY44KzQg=";
> +  src = fetchFromGitHub {
> +    owner = "scoder";
> +    repo = "lupa";
> +    tag = "lupa-${finalAttrs.version}";
> +    hash = "sha256-EBuNrobXwTFNftNQ6Z81C/ICnkOL663pKnTbEQmoyOI=";

error: hash mismatch in fixed-output derivation '/nix/store/j23vmc2fcr0nmfvi3834ym8vbpkzr2m2-source.drv':
         specified: sha256-EBuNrobXwTFNftNQ6Z81C/ICnkOL663pKnTbEQmoyOI=
            got:    sha256-JlKxisVd0sbLcmVjzyFEkbUDAornAoCWekpASl6qeY4=
