From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:43:33 +0000
Message-ID: <564752.rc4175222016@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175222016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -51,13 +56,55 @@ buildGoModule (finalAttrs: {
>  
>    pname = "nordvpn-cli";
>  
> +  # adds a --hosts-readonly flag to nordvpnd, backed by a HostnameSetter
> +  # that never touches /etc/hosts -- used instead of patching
> +  # networker.go's error handling directly, so read-only handling is
> +  # explicit and independently unit-tested.

```suggestion
  # adds a --hosts-readonly flag that makes nordvpn never touch /etc/hosts
```
