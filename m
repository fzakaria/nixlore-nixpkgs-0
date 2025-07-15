From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ziti: init at v1.5.4
Date: Tue, 15 Jul 2025 07:04:43 +0000
Message-ID: <425154.rc2206593280@nixpkgs.nixlore.dev>
In-Reply-To: <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
References: <425154@nixpkgs.nixlore.dev> <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425154#discussion_r2206593280
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-w"
> +    "-X github.com/openziti/ziti/common/version.Version=v${version}"
> +    "-X github.com/openziti/ziti/common/version.Revision=v${version}"
> +  ];
> +
> +  meta = {
> +    description = "A CLI for working with a Ziti deployment.";
> +    changelog = "https://github.com/openziti/ziti/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/openziti/ziti/releases/tag/v${finalAttrs.version}";
```
