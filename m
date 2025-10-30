From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakehttp: init at 0.9.18
Date: Thu, 30 Oct 2025 18:20:00 +0000
Message-ID: <457016.rc2479080669@nixpkgs.nixlore.dev>
In-Reply-To: <457016.patch.27ea5b1a4615@nixpkgs.nixlore.dev>
References: <457016@nixpkgs.nixlore.dev> <457016.patch.27ea5b1a4615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457016#discussion_r2479080669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakehttp/package.nix b/pkgs/by-name/fa/fakehttp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Obfuscate all your TCP connections into HTTP protocol";
> +    homepage = "https://github.com/MikeWang000000/FakeHTTP";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
