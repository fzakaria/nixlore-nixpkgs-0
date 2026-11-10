From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: fix stop handling and firewall ports
Date: Tue, 10 Nov 2026 01:34:44 +0000
Message-ID: <563182.rc4520112505@nixpkgs.nixlore.dev>
In-Reply-To: <563182.rc4514731711@nixpkgs.nixlore.dev>
References: <563182@nixpkgs.nixlore.dev> <563182.rc4514731711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563182#discussion_r4520112505
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
> @@ -134,6 +143,7 @@ in
>          ++ lib.optionals cfg.openFirewallWebPorts [
>            8043 # web port (HTTPS)
>            8088 # web port (HTTP)
> +          8843 # portal port (HTTPS)

Thanks, good suggestion and extracted into `openFirewallPortalPorts`
