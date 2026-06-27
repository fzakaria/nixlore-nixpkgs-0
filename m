From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Sat, 27 Jun 2026 05:52:31 +0000
Message-ID: <505159.rc3485377375@nixpkgs.nixlore.dev>
In-Reply-To: <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev> <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#discussion_r3485377375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    echo '#define GIT_COMMIT_MESSAGE "${finalAttrs.src.rev}\n"' >> src/git_info.hpp
> +    echo '#define GIT_COMMIT_DATE "${lib.removePrefix "0-unstable-" finalAttrs.version}"' >> src/git_info.hpp
> +
> +    runHook postConfigure
> +  '';
> +
> +  # sysboard tries to manually `dlopen`'s its library component
> +  # again, use nix's path

```suggestion
```
