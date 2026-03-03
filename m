From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mihomo: add an option for processes info
Date: Tue, 03 Mar 2026 11:56:59 +0000
Message-ID: <436367.rc2877846079@nixpkgs.nixlore.dev>
In-Reply-To: <436367.rc2875903164@nixpkgs.nixlore.dev>
References: <436367@nixpkgs.nixlore.dev> <436367.rc2875903164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436367#discussion_r2877846079
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
> @@ -52,6 +60,10 @@ in
>  
>        Keep in mind, that you still need to enable TUN mode manually in Mihomo's configuration
>      '';
> +
> +    processesInfo = lib.mkEnableOption ''
> +      necessary permission for Mihomo's systemd service for rules with processes info such as process-name.

In original file, tunMode's doc said **permission**. Should I update it as well?
