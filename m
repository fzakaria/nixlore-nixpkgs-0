From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: init at 1.0.0
Date: Thu, 31 Jul 2025 00:54:28 +0000
Message-ID: <429561.rc2244126032@nixpkgs.nixlore.dev>
In-Reply-To: <429561.patch.2d600db3aff6@nixpkgs.nixlore.dev>
References: <429561@nixpkgs.nixlore.dev> <429561.patch.2d600db3aff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429561#discussion_r2244126032
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-olm/package.nix b/pkgs/by-name/fo/fosrl-olm/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Tunneling client for Pangolin";

```suggestion
    description = "Tunneling client for Newt sites";
```
That's Newt, not Olm.
