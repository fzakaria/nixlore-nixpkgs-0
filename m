From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:53:20 +0000
Message-ID: <564752.rc4175261007@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175261007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
> @@ -85,6 +90,12 @@
>          self.verify_nordvpn_user()
>          self.verify_nordvpn_group()
>          self.verify_services()
> +        self.verify_trusted_interfaces()
> +
> +        # norduserd/fileshare related tests (vet socket changes applied via source patch)

```suggestion
```
