From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Mon, 29 Sep 2025 22:11:08 +0000
Message-ID: <445583.rc2389383204@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2377313712@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2377313712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2389383204
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,64 @@
> [...]
> +    systemd.user.services.ringboard-server = {
> +      description = "Ringboard server";
> +      documentation = [ "https://github.com/SUPERCILEX/clipboard-history" ];
> +      after = [ "multi-user.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "notify";
> +        Environment = "RUST_LOG=trace";

@magnetophon still relevant I believe
