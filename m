From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 24 Aug 2026 14:53:03 +0000
Message-ID: <552262.rc3844632877@nixpkgs.nixlore.dev>
In-Reply-To: <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.patch.e59c449fab5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3844632877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +  libpulseaudio,
> +  pipewire,
> +  darwin,
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +  nix-update-script,
> +  withPuppeteer ? false,
> +  withWaylandScreencast ? false,

```suggestion
```
That feature is tiny, we can enable it always
