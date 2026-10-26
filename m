From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Mon, 26 Oct 2026 14:38:50 +0000
Message-ID: <579111.rc4378541177@nixpkgs.nixlore.dev>
In-Reply-To: <579111.patch.6a64a83b55d6@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev> <579111.patch.6a64a83b55d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#discussion_r4378541177
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosmocom/default.nix b/pkgs/development/python-modules/pyosmocom/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Python osmocom core libraries";
> +    homepage = "https://gitea.osmocom.org/osmocom/pyosmocom";
> +    license = lib.licenses.gpl2;

`gpl2Plus` -> https://gitea.osmocom.org/osmocom/pyosmocom/src/branch/master/src/osmocom/gsmtap.py#L13
