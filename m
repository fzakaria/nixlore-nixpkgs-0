From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Thu, 01 Jan 2026 19:56:34 +0000
Message-ID: <471304.rc2656578723@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2656578723
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      description = "Simple Go library to toggle on and off system pac for various OS";
> +      homepage = "https://github.com/getlantern/pac";
> +      license = lib.licenses.unfree;

```suggestion
      description = "Change proxy auto-config settings of operation system";
      homepage = "https://github.com/getlantern/pac-cmd";
      license = lib.licenses.asl20;
```
