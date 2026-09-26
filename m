From: "RichardFevrier" <RichardFevrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/netbird:_add_client_options_for_DNS,_rout?= =?utf-8?q?ing,_SSH,_rosenpass_an=E2=80=A6?=
Date: Sat, 26 Sep 2026 11:37:25 +0000
Message-ID: <487627.rc4111254946@nixpkgs.nixlore.dev>
In-Reply-To: <487627.rc3680602415@nixpkgs.nixlore.dev>
References: <487627@nixpkgs.nixlore.dev> <487627.rc3680602415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487627#discussion_r4111254946
X-GitHub-Login: RichardFevrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -86,6 +86,117 @@ Each Netbird client service by default:
> [...]
> +
> +### DNS {#module-services-netbird-dns}
> +
> +```nix
> +{
> +  services.netbird.clients.work = {
> +    port = 51820;
> +    extraEnvironment = {

[hint](https://github.com/NixOS/nixpkgs/pull/487627#issuecomment-3953357091)
