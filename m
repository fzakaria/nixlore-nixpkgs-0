From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1204.1105
Date: Mon, 07 Dec 2026 22:20:33 +0000
Message-ID: <593842.rc4832896396@nixpkgs.nixlore.dev>
In-Reply-To: <593842.patch.8b10d57db780@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.patch.8b10d57db780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4832896396
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "ReBirth RB-338 reimplementation";
> +    homepage = "https://github.com/pingw33n/OpenRB-338";

```suggestion
    homepage = "https://pingw33n.github.io/OpenRB-338/";
```
