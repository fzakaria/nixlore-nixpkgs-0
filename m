From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmedeus: init at 5.0.3
Date: Sun, 14 Jun 2026 15:12:06 +0000
Message-ID: <531663.rc3409745495@nixpkgs.nixlore.dev>
In-Reply-To: <531663.patch.c1fd35342b6b@nixpkgs.nixlore.dev>
References: <531663@nixpkgs.nixlore.dev> <531663.patch.c1fd35342b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531663#discussion_r3409745495
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmedeus/package.nix b/pkgs/by-name/os/osmedeus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doInstallCheck = true;
> +
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Modern Orchestration Engine for Security";

```suggestion
    description = "Modern Orchestration Engine for Security";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
