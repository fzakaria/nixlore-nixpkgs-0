From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse_cli: init at 1.16.4
Date: Tue, 30 Dec 2025 10:35:08 +0000
Message-ID: <475017.rc2652714130@nixpkgs.nixlore.dev>
In-Reply-To: <475017.rc2651558018@nixpkgs.nixlore.dev>
References: <475017@nixpkgs.nixlore.dev> <475017.rc2651558018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475017#discussion_r2652714130
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse_cli/package.nix b/pkgs/by-name/mo/morse_cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "morse-cli";
> +  version = "1.16.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "MorseMicro";
> +    repo = "morse_cli";
> +    tag = "${version}";

Fixed @ https://github.com/NixOS/nixpkgs/pull/475017/commits/21220524c94c9999ef332844cdb901fd39955d29.
