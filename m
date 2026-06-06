From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Sat, 06 Jun 2026 20:51:50 +0000
Message-ID: <495731.rc3368216272@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3367312974@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3367312974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3368216272
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,447 @@
> [...]
> +        options = {
> +          qbt = mkOption {
> +            description = "This section defines your qBittorrent instance";
> +            type = submodule {
> +              options = {
> +                host = mkOption {
> +                  type = str;
> +                  default = "localhost:8080";

Good idea, I have implemented this now
