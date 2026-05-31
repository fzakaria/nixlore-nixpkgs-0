From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oshu: init at 2.0.3
Date: Sun, 31 May 2026 07:12:56 +0000
Message-ID: <523713.rc3329848977@nixpkgs.nixlore.dev>
In-Reply-To: <523713.rc3299515503@nixpkgs.nixlore.dev>
References: <523713@nixpkgs.nixlore.dev> <523713.rc3299515503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523713#discussion_r3329848977
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oshu/package.nix b/pkgs/by-name/os/oshu/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "oshu";
> +  version = "2.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "fmang";
> +    repo = "oshu";
> +    tag = "${finalAttrs.version}";

done
