From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Mon, 07 Sep 2026 15:46:55 +0000
Message-ID: <560735.rc3951176790@nixpkgs.nixlore.dev>
In-Reply-To: <560735.rc3946486999@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.rc3946486999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3951176790
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,94 @@
> [...]
> +      createHome = true;
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d /var/run/windscribe 0775 root windscribe -"
> +      "d /var/log/windscribe 0775 root windscribe -"
> +      "d /var/lib/windscribe 0775 root windscribe -"
> +      "d /etc/windscribe 0755 root root -"

Thx!
