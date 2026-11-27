From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Fri, 27 Nov 2026 22:02:39 +0000
Message-ID: <562711.rc4723948884@nixpkgs.nixlore.dev>
In-Reply-To: <562711.rc4715982960@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev> <562711.rc4715982960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#discussion_r4723948884
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhythia/package.nix b/pkgs/by-name/rh/rhythia/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://wiki.rhythia.net/";
> +    description = "Aim-based rhythm game client built in Godot 4";
> +    license = lib.licenses.agpl3Only;
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"

an example of the package being potentially broken on a not officially supported platform was actually `aarch64-linux`, I had to make this https://github.com/Rhythia/Client/pull/179 to get it working there
