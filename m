From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libselinux: 3.10 -> 3.11; restorecond: init at 3.11
Date: Fri, 02 Oct 2026 01:30:04 +0000
Message-ID: <565823.rc4162085965@nixpkgs.nixlore.dev>
In-Reply-To: <565823.patch.636c2fbb900a@nixpkgs.nixlore.dev>
References: <565823@nixpkgs.nixlore.dev> <565823.patch.636c2fbb900a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565823#discussion_r4162085965
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restorecond/package.nix b/pkgs/by-name/re/restorecond/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "SELinux automatic relabeling daemon";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "restorecond";
> +    maintainers = with lib.maintainers; [

You can just `inherit (libsepol) maintainers`
