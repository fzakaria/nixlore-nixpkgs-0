From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Sat, 30 Aug 2025 21:56:50 +0000
Message-ID: <438722.rc2312126511@nixpkgs.nixlore.dev>
In-Reply-To: <438722.patch.fd58da0cab6f@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.patch.fd58da0cab6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r2312126511
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash-clipboard/package.nix b/pkgs/by-name/st/stash-clipboard/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "Wayland clipboard manager with fast persistent history and multi-media support";
> +    homepage = "https://github.com/NotAShelf/stash";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [
> +      NotAShelf
> +      fazzi
> +    ];
> +    mainProgram = "stash";

```suggestion
  meta = {
    description = "Wayland clipboard manager with fast persistent history and multi-media support";
    homepage = "https://github.com/NotAShelf/stash";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [
      NotAShelf
      fazzi
    ];
    mainProgram = "stash";
```

Nested `with ...;` attributes are discouraged.
