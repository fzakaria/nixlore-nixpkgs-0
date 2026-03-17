From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Tue, 17 Mar 2026 14:00:49 +0000
Message-ID: <500692.rc2946999037@nixpkgs.nixlore.dev>
In-Reply-To: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev> <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#discussion_r2946999037
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "obdautodoctor";
> +  version = "5.1.8";
> +
> +  meta = {

Please set [`meta.license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license) and `meta.maintainers`, including yourself to start
