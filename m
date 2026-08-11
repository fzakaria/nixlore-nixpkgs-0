From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Tue, 11 Aug 2026 18:04:06 +0000
Message-ID: <551146.rc3760484586@nixpkgs.nixlore.dev>
In-Reply-To: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3760484586
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "This is a library to access Binary Log File (BLF) files from Vector Informatik";
> +    homepage = "https://github.com/Technica-Engineering/vector_blf";
> +    changelog = "https://github.com/Technica-Engineering/vector_blf/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
We try not to use `gpl{2,3}` anymore in favor of `gpl{2,3}{Only,Plus}`.  Here, `gpl3Plus` is appropriate as indicated in [`LICENSES`](https://github.com/Technica-Engineering/vector_blf/tree/3512fc2ddca43248c95b773905d9c3ba46bc6570/LICENSES)
