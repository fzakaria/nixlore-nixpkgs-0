From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnstt: init at 0-unstable-2026-01-25
Date: Mon, 02 Feb 2026 17:34:46 +0000
Message-ID: <485967.rc2755493835@nixpkgs.nixlore.dev>
In-Reply-To: <485967.patch.defcec98a543@nixpkgs.nixlore.dev>
References: <485967@nixpkgs.nixlore.dev> <485967.patch.defcec98a543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485967#discussion_r2755493835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnstt/package.nix b/pkgs/by-name/dn/dnstt/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +  vendorHash = "sha256-fWH2pwLRDemFZP3yqxG15YpvdtyIjJvpmLckhaloMvA=";
> +  subPackages = [
> +    "dnstt-server"
> +    "dnstt-client"
> +  ];
> +  meta = {
> +    description = "A DNS tunnel that can use DNS over HTTPS (DoH) and DNS over TLS (DoT) resolvers";

```suggestion
  vendorHash = "sha256-fWH2pwLRDemFZP3yqxG15YpvdtyIjJvpmLckhaloMvA=";

  subPackages = [
    "dnstt-server"
    "dnstt-client"
  ];

  meta = {
    description = "DNS tunnel that can use DNS over HTTPS (DoH) and DNS over TLS (DoT) resolvers";
```
