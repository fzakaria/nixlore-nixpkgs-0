From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undock: init at 0.10.0
Date: Thu, 27 Nov 2025 20:04:57 +0000
Message-ID: <465564.rc2569886964@nixpkgs.nixlore.dev>
In-Reply-To: <465564.patch.1f80447ba5a1@nixpkgs.nixlore.dev>
References: <465564@nixpkgs.nixlore.dev> <465564.patch.1f80447ba5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465564#discussion_r2569886964
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    description = "Extract contents of a container image in a local folder";
> +    homepage = "https://crazymax.dev/undock/";
> +    license = licenses.mit;
> +    mainProgram = "undock";
> +    maintainers = with lib.maintainers; [
> +      nolith
> +    ];
> +    platforms = lib.platforms.all;

```suggestion
```
Go builder already provides a sane default
