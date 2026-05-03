From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 13:45:13 +0000
Message-ID: <515904.rc3178198502@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177393429@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177393429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3178198502
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +    "192.0.2.0/24"
> +    "192.88.99.0/24"
> +    "192.168.0.0/16"
> +    "198.18.0.0/15"
> +    "198.51.100.0/24"
> +    "203.0.113.0/24"
> +    "224.0.0.0/4"
> +    "240.0.0.0/4"

I went through that wikipedia list and it seems to have this one that I don't see in this PR:
233.252.0.0/24
