From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lelwel: init at 0.10.0
Date: Sun, 17 Aug 2025 21:37:52 +0000
Message-ID: <434545.rc2281029715@nixpkgs.nixlore.dev>
In-Reply-To: <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
References: <434545@nixpkgs.nixlore.dev> <434545.patch.f97b7d9f07e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434545#discussion_r2281029715
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lelwel/package.nix b/pkgs/by-name/le/lelwel/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "lelwel";
> +  version = "0.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "0x2a-42";
> +    repo = "lelwel";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-RGmLKIU8DYy+b3dLVNrRlfJTlylDpoJZnc/7nGJ63rE=";

```suggestion
    hash = "sha256-mgGRVu7S6fD9kQSlkMPjcHZ0faRsoPvCzrXmKc2dMmo=";
```

Wrong hash
