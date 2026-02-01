From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnstt: init at 0-unstable-2026-01-25
Date: Sun, 01 Feb 2026 22:58:47 +0000
Message-ID: <485967.rc2752080449@nixpkgs.nixlore.dev>
In-Reply-To: <485967.patch.defcec98a543@nixpkgs.nixlore.dev>
References: <485967@nixpkgs.nixlore.dev> <485967.patch.defcec98a543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485967#discussion_r2752080449
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnstt/package.nix b/pkgs/by-name/dn/dnstt/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    "dnstt-client"
> +  ];
> +  meta = {
> +    description = "dnstt is a DNS tunnel that can use DNS over HTTPS (DoH) and DNS over TLS (DoT) resolvers.";
> +    homepage = "https://www.bamsoftware.com/software/dnstt";
> +    license = lib.licenses.cc0;
> +    maintainers = with lib.maintainers; [ nix-julia ];
> +  };

```suggestion
    platforms = lib.platforms.linux;
  };
```
