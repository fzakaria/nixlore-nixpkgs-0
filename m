From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kairpods: init at 0.2.0
Date: Mon, 20 Oct 2025 16:52:19 +0000
Message-ID: <453160.rc2445578703@nixpkgs.nixlore.dev>
In-Reply-To: <453160.patch.f3c321c7ec52@nixpkgs.nixlore.dev>
References: <453160@nixpkgs.nixlore.dev> <453160.patch.f3c321c7ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453160#discussion_r2445578703
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kairpods/package.nix b/pkgs/by-name/ka/kairpods/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Native AirPods® integration for KDE Plasma 6 powered by a modern, low-latency Rust backend.";
> +    homepage = "https://github.com/can1357/kAirPods";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.hjsmarais ];

use `maintainers = with lib.maintainers; [ your-name ];`
