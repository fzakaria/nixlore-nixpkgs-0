From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vex-tui: init at 2.0.1
Date: Fri, 05 Dec 2025 19:45:49 +0000
Message-ID: <466250.rc2593799227@nixpkgs.nixlore.dev>
In-Reply-To: <466250.r3546208833@nixpkgs.nixlore.dev>
References: <466250@nixpkgs.nixlore.dev> <466250.r3546208833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466250#discussion_r2593799227
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-PvaV0tJjIVppB36Cxg4aAKX0MBjgFC5S4GTs1zHxCCU=";
> +
> +  meta = {
> +    description = "A beautiful, fast, and feature-rich terminal-based Excel and CSV viewer built with Go. ";
> +    homepage = "https://github.com/CodeOne45/vex-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Inarizxc ];
> +    platforms = lib.platforms.linux;

```suggestion
```
unnecessary, the program is multiplatform (also I can't run Nixpkgs-review to test if it builds on Darwin)
