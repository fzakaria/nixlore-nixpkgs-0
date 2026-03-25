From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Wed, 25 Mar 2026 06:13:30 +0000
Message-ID: <502829.rc2986043170@nixpkgs.nixlore.dev>
In-Reply-To: <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev> <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829#discussion_r2986043170
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = {
> +    description = "Fast, remote-first, multi-host TUI log viewer with timeline histogram";
> +    homepage = "https://github.com/dimonomid/nerdlog";
> +    changelog = "https://github.com/dimonomid/nerdlog/releases/tag/v${version}";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ tophcodes ];
> +    mainProgram = "nerdlog";

```suggestion
    changelog = "https://github.com/dimonomid/nerdlog/releases/tag/${finalAttrs.src.tag}";
    description = "Fast, remote-first, multi-host TUI log viewer with timeline histogram";
    homepage = "https://github.com/dimonomid/nerdlog";
    license = lib.licenses.bsd2;
    mainProgram = "nerdlog";
    maintainers = with lib.maintainers; [ tophcodes ];
```
