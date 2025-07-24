From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Thu, 24 Jul 2025 04:58:39 +0000
Message-ID: <427952.rc2227342520@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2227342520
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
> @@ -0,0 +1,135 @@
> [...]
> +    };
> +
> +    # (Optional) Add an rsyslog rule to isolate ARM logs (if rsyslog is used)
> +    # This would direct ARM's logs to /var/log/arm.log, similar to the upstream installer:contentReference[oaicite:13]{index=13}:
> +    # services.rsyslog.extraConfig = ''
> +    #   if $programname == "ARM" then /var/log/arm.log
> +    # '';
> +  };

And you also must set yourself in `meta.maintainers`
