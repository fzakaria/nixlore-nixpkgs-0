From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vacask: 0.3.3 -> 0.3.4
Date: Fri, 20 Nov 2026 11:30:02 +0000
Message-ID: <590780.rc4641896726@nixpkgs.nixlore.dev>
In-Reply-To: <590780.patch.81975b560970@nixpkgs.nixlore.dev>
References: <590780@nixpkgs.nixlore.dev> <590780.patch.81975b560970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590780#discussion_r4641896726
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
> @@ -116,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
>        simulator with a device library built from Verilog-A modules.
>      '';
>      homepage = "https://codeberg.org/arpadbuermen/VACASK";
> -    changelog = "https://codeberg.org/arpadbuermen/VACASK/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://codeberg.org/arpadbuermen/VACASK/releases/tag/_${finalAttrs.version}";

We don't have to do this if we switch back to `tag` in `src`.
