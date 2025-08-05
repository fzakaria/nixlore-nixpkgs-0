From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctrld: init at 1.4.5
Date: Tue, 05 Aug 2025 21:59:46 +0000
Message-ID: <431210.rc2255432042@nixpkgs.nixlore.dev>
In-Reply-To: <431210.patch.502fc5e329ba@nixpkgs.nixlore.dev>
References: <431210@nixpkgs.nixlore.dev> <431210.patch.502fc5e329ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431210#discussion_r2255432042
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/Control-D-Inc/ctrld/cmd/cli.version=${version}"
> +    "-X github.com/Control-D-Inc/ctrld/cmd/cli.commit=${src.rev}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A highly configurable, multi-protocol DNS forwarding proxy";

```suggestion
    description = "Highly configurable, multi-protocol DNS forwarding proxy";
```
