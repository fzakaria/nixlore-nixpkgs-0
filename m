From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.capnp-rpc{,-net,-unix}: init at 2.1.2
Date: Sun, 27 Sep 2026 07:38:11 +0000
Message-ID: <565838.rc4114510832@nixpkgs.nixlore.dev>
In-Reply-To: <565838.patch.dd6cdf39477e@nixpkgs.nixlore.dev>
References: <565838@nixpkgs.nixlore.dev> <565838.patch.dd6cdf39477e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565838#discussion_r4114510832
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp-rpc/net.nix b/pkgs/development/ocaml-modules/capnp-rpc/net.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage (finalAttrs: {
> +  pname = "capnp-rpc-net";
> +
> +  minimalOCamlVersion = "5.2";
> +
> +  inherit (capnp-rpc) src version;
> +
> +  postPatch = ''

please add a comment here (or even better, nudge upstream or PR them to bump x509 dep)
