From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfrida-core: init at 17.2.17
Date: Sat, 06 Sep 2025 13:38:47 +0000
Message-ID: <439737.rc2327426289@nixpkgs.nixlore.dev>
In-Reply-To: <439737.patch.8c1980682223@nixpkgs.nixlore.dev>
References: <439737@nixpkgs.nixlore.dev> <439737.patch.8c1980682223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439737#discussion_r2327426289
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfrida-core/package.nix b/pkgs/by-name/li/libfrida-core/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tar -xf $src -C .
> +    install -Dm755 libfrida-core.a -t $out/lib
> +    install -Dm644 frida-core.h -t $out/include
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Frida core library intended for static linking into bindings ";

Remove the trailing space at the end of the description string.
```suggestion
    description = "Frida core library intended for static linking into bindings";
```
