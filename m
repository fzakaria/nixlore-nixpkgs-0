From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Thu, 20 Aug 2026 15:14:06 +0000
Message-ID: <549846.rc3822852174@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3822852174
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreqos.nix b/nixos/tests/libreqos.nix
> @@ -0,0 +1,106 @@
> [...]
> +            Circuit ID,Circuit Name,Device ID,Device Name,Parent Node,MAC,IPv4,IPv6,Download Min Mbps,Upload Min Mbps,Download Max Mbps,Upload Max Mbps,Comment
> +            1,Test Circuit,1,Test Device,AP_A,,100.64.0.2,,10,10,100,100,
> +          '';
> +        in
> +        [
> +          "d /var/lib/libreqos 0755 root root -"
> +          "L+ /var/lib/libreqos/network.json - - - - ${network}"
> +          "L+ /var/lib/libreqos/ShapedDevices.csv - - - - ${dev}"

Doesn't libreqos support that .d pattern? That would simplify things
