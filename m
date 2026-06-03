From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwybars: init at 0.2.0
Date: Wed, 03 Jun 2026 15:05:17 +0000
Message-ID: <527243.rc3349602966@nixpkgs.nixlore.dev>
In-Reply-To: <527243.patch.eec35ba83aaa@nixpkgs.nixlore.dev>
References: <527243@nixpkgs.nixlore.dev> <527243.patch.eec35ba83aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527243#discussion_r3349602966
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kw/kwybars/package.nix b/pkgs/by-name/kw/kwybars/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = {
> +    description = "GTK4 real-time audio visualizer overlay for Wayland";
> +    homepage = "https://github.com/naurissteins/Kwybars";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ naurissteins ];
> +    platforms = lib.platforms.linux;
> +    mainProgram = "kwybars-daemon";

Should the daemon be the main program? In this case I'd even argue that there shouldn't be a main program at all, as it could be ambiguous which one it is.

This is up to you tho, as you are the developer of the software and I haven't personally used it.
