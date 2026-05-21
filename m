From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns-vanity: init at 1.1.0
Date: Thu, 21 May 2026 02:23:23 +0000
Message-ID: <471617.rc3278274671@nixpkgs.nixlore.dev>
In-Reply-To: <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
References: <471617@nixpkgs.nixlore.dev> <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471617#discussion_r3278274671
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns-vanity/package.nix b/pkgs/by-name/pk/pkdns-vanity/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A generator for vanity PKDNS domain names";

```suggestion
    description = "Generator for vanity PKDNS domain names";
```
