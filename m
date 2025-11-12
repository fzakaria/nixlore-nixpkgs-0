From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nebula-lighthouse-service: init at 2.0.0
Date: Wed, 12 Nov 2025 04:58:48 +0000
Message-ID: <454855.rc2516780247@nixpkgs.nixlore.dev>
In-Reply-To: <454855.patch.9f316d886cdf@nixpkgs.nixlore.dev>
References: <454855@nixpkgs.nixlore.dev> <454855.patch.9f316d886cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454855#discussion_r2516780247
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula-lighthouse-service.nix b/nixos/modules/services/networking/nebula-lighthouse-service.nix
> @@ -0,0 +1,59 @@
> [...]
> +    enable = lib.mkEnableOption ''If enabled, NixOS will enable a systemd unit for nebula-lighthouse-service'';
> +    settings = lib.mkOption {
> +      type = settingsFormat.type;
> +      default = { };
> +      description = ''
> +        Configuration for nebula-lighthouse-service.
> +      '';
> +      example = ''

```
example = {
  max-port = 65535;
  min-port = 49152;
  "webserver.ip" = "127.0.0.1";
  "webserver.port" = 8080;
}
```
