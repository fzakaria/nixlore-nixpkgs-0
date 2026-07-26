From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Sun, 26 Jul 2026 19:04:24 +0000
Message-ID: <495731.rc3653207638@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3653207638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,439 @@
> [...]
> +          qbt = mkOption {
> +            description = "This section defines your qBittorrent instance";
> +            type = submodule {
> +              options = {
> +                host = mkOption {
> +                  type = str;
> +                  default = "localhost:${config.services.qbittorrent.webuiPort}";
> +                  defaultText = "localhost:8080";

```suggestion
                  defaultText = "localhost:\${config.services.qbittorrent.webuiPort}";
```
