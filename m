From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rpki-client: init at 9.6
Date: Sun, 19 Oct 2025 07:51:25 +0000
Message-ID: <446920.rc2442861300@nixpkgs.nixlore.dev>
In-Reply-To: <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev> <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920#discussion_r2442861300
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mkdir ./openbsd
> +    cp -r ${openbsd}/* ./openbsd/
> +    chmod -R +w ./openbsd
> +    ./autogen.sh
> +  '';
> +
> +  meta = {
> +    description = "rpki-client is a FREE, easy-to-use implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements";

```suggestion
    description = "Implementation of the Resource Public Key Infrastructure (RPKI) for Relying Parties (RP) to facilitate validation of BGP announcements";
```
