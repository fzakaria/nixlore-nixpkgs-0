From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] walls: init at 0.13.4
Date: Wed, 12 Aug 2026 17:49:39 +0000
Message-ID: <551527.rc3768911704@nixpkgs.nixlore.dev>
In-Reply-To: <551527.patch.818d43464e5d@nixpkgs.nixlore.dev>
References: <551527@nixpkgs.nixlore.dev> <551527.patch.818d43464e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551527#discussion_r3768911704
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walls/package.nix b/pkgs/by-name/wa/walls/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "tui_with_pty_exits_cleanly_on_quit"
> +  ];
> +
> +  # Config/state paths expand under HOME; point at TMPDIR in the sandbox.
> +  preCheck = ''
> +    export HOME="$TMPDIR/walls-test-home"
> +    mkdir -p "$HOME"
> +  '';

```suggestion
```
