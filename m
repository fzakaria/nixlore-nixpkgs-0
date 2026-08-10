From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sysd-manager: init at 2.20.10
Date: Mon, 10 Aug 2026 03:11:29 +0000
Message-ID: <550950.rc3746353467@nixpkgs.nixlore.dev>
In-Reply-To: <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev> <550950.patch.5b5962bc0e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950#discussion_r3746353467
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +        --replace-quiet '{EXECUTABLE}' "$out/bin/sysd-manager-proxy" \
> +        --replace-quiet '{INTERFACE}' 'io.github.plrigaux.SysDManager' \
> +        --replace-quiet '{SERVICE_ID}' 'sysd-manager-proxy'
> +
> +      cp -r "./target/locale" "$out/share/"
> +    '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
