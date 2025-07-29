From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] probe-rs-udev-rules: init at 1.0.0
Date: Tue, 29 Jul 2025 04:06:00 +0000
Message-ID: <429085.rc2238384851@nixpkgs.nixlore.dev>
In-Reply-To: <429085.rc2238380881@nixpkgs.nixlore.dev>
References: <429085@nixpkgs.nixlore.dev> <429085.rc2238380881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429085#discussion_r2238384851
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "probe-rs-udev-rules";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://probe.rs/files/69-probe-rs.rules";

Now that's a better source
https://github.com/probe-rs/webpage/blob/044a6bc2d87cecb1784d0def1f460a3dfbc062eb/public/files/69-probe-rs.rules#L4
