From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Sat, 25 Jul 2026 16:08:13 +0000
Message-ID: <543024.rc3650489490@nixpkgs.nixlore.dev>
In-Reply-To: <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3650489490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +      - '-Dtmm.useexternaltools=false'"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A media management tool";
> +    homepage = "https://www.tinymediamanager.org/";

```suggestion
  meta = {
    description = "Media management tool";
    homepage = "https://www.tinymediamanager.org/";
```
