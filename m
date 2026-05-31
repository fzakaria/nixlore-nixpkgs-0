From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dustracing2d: init at 2.2.0
Date: Sun, 31 May 2026 07:25:36 +0000
Message-ID: <524055.rc3329862024@nixpkgs.nixlore.dev>
In-Reply-To: <524055.rc3326789106@nixpkgs.nixlore.dev>
References: <524055@nixpkgs.nixlore.dev> <524055.rc3326789106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524055#discussion_r3329862024
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dustracing2d/package.nix b/pkgs/by-name/du/dustracing2d/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dustracing2d";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "juzzlin";
> +    repo = "DustRacing2D";
> +    tag = "${finalAttrs.version}";

done
