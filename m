From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 12:45:43 +0000
Message-ID: <501366.rc3006168677@nixpkgs.nixlore.dev>
In-Reply-To: <501366.rc3006051915@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.rc3006051915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3006168677
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    electron
> +    copyDesktopItems
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Yrnh9634K770l9WxKS7CddkWds2fhULd3aGhsOBHBN8=";
> +    fetcherVersion = 1;

fetcherVersion = 1
```
$ nix path-info -Sh ./result
/nix/store/4v8b0gmi13cf35z6ycnacjccndaj0g81-webeep-sync-1.0.3-unstable-2026-03-24	   1.7 GiB
```
fetcherVersion = 3
```
$ nix path-info -Sh ./result
/nix/store/ym5fl1dchiqph8qcm3px3bg00v38dd29-webeep-sync-1.0.3-unstable-2026-03-24	   1.7 GiB
```
