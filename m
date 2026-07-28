From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readium: init at 0.10.1
Date: Tue, 28 Jul 2026 13:52:16 +0000
Message-ID: <546525.rc3666082296@nixpkgs.nixlore.dev>
In-Reply-To: <546525.patch.e3da729836e8@nixpkgs.nixlore.dev>
References: <546525@nixpkgs.nixlore.dev> <546525.patch.e3da729836e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546525#discussion_r3666082296
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readium/package.nix b/pkgs/by-name/re/readium/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "readium";
> +    repo = "cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-D7Qpf+6qMdXWQ35zdIBZTVpT6zJEK7TVpjpLDPg+/n0=";
> +  };
> +  vendorHash = "sha256-Jph5NafR7PSrH2ub+85Cd/QxHPi6UyvyDJdlfsJrQNw=";
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
This way, applying actual patches (if any are ever needed in the future) will be easier.
