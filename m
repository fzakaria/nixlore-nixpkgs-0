From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sat, 08 Aug 2026 16:21:57 +0000
Message-ID: <550244.rc3741065029@nixpkgs.nixlore.dev>
In-Reply-To: <550244.r4889151916@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev> <550244.r4889151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#discussion_r3741065029
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      cp "packages/$workspace/package.json" "$packageDir/packages/$workspace/package.json"
> +      cp -R "packages/$workspace/dist" "$packageDir/packages/$workspace/dist"
> +    done
> +    for path in docs examples skills; do
> +      cp -R "packages/coding-agent/$path" "$packageDir/packages/coding-agent/$path"
> +    done
> +
> +    ${linuxCleanupPhase}

```suggestion
    ${zeroMqCleanupPhase}
```
