From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper, libswell: fix directory opening
Date: Sun, 23 Nov 2025 22:47:48 +0000
Message-ID: <464248.rc2554387599@nixpkgs.nixlore.dev>
In-Reply-To: <464248.patch.338e992ec33c@nixpkgs.nixlore.dev>
References: <464248@nixpkgs.nixlore.dev> <464248.patch.338e992ec33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464248#discussion_r2554387599
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libswell/package.nix b/pkgs/by-name/li/libswell/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    maintainers = with maintainers; [
> +      viraptor
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
      viraptor
      pancaek
    ];
```
You can add me as a maintainer too :)
