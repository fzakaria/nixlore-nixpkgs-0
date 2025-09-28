From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noxdir: init at 0.9.0
Date: Sun, 28 Sep 2025 16:47:30 +0000
Message-ID: <445937.rc2386195820@nixpkgs.nixlore.dev>
In-Reply-To: <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
References: <445937@nixpkgs.nixlore.dev> <445937.patch.75db06847d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445937#discussion_r2386195820
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noxdir/package.nix b/pkgs/by-name/no/noxdir/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "Terminal utility for visualizing file system usage.";
> +    homepage = "https://github.com/crumbyte/noxdir";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

```suggestion
```
noxdir works on darwin as well.
