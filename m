From: "naurissteins" <naurissteins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwybars: init at 0.2.0
Date: Thu, 04 Jun 2026 14:22:57 +0000
Message-ID: <527243.rc3356683894@nixpkgs.nixlore.dev>
In-Reply-To: <527243.rc3349602966@nixpkgs.nixlore.dev>
References: <527243@nixpkgs.nixlore.dev> <527243.rc3349602966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527243#discussion_r3356683894
X-GitHub-Login: naurissteins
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

You're right, it shouldn't be a main program! Thanks!
