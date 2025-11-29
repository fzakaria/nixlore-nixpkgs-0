From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Sat, 29 Nov 2025 18:52:25 +0000
Message-ID: <466042.rc2573139152@nixpkgs.nixlore.dev>
In-Reply-To: <466042.patch.d142f89e6772@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev> <466042.patch.d142f89e6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#discussion_r2573139152
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/slimevr-server.nix b/nixos/modules/services/hardware/slimevr-server.nix
> @@ -0,0 +1,42 @@
> [...]
> +      description = "SlimeVR Server";
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";

nit: As this is the default, we can omit this.
```suggestion
```
