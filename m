From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cockpit-zfs: init
Date: Fri, 28 Aug 2026 21:46:13 +0000
Message-ID: <557236.rc3884255255@nixpkgs.nixlore.dev>
In-Reply-To: <557236.patch.bdfbbaafa700@nixpkgs.nixlore.dev>
References: <557236@nixpkgs.nixlore.dev> <557236.patch.bdfbbaafa700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557236#discussion_r3884255255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockpit-zfs.nix b/nixos/tests/cockpit-zfs.nix
> @@ -0,0 +1,257 @@
> [...]
> +        "zpool create ${pool} /dev/vdb1",
> +        "zfs create ${pool}/data",
> +        "zfs create ${pool}/data/important",
> +        "udevadm settle",
> +    )
> +
> +    client.wait_until_succeeds("curl -k https://server:7890 -o /dev/stderr")
> +    print(client.succeed("whoami"))

```suggestion
```
