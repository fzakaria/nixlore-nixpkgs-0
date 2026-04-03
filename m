From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Fri, 03 Apr 2026 16:19:44 +0000
Message-ID: <506315.rc3033459439@nixpkgs.nixlore.dev>
In-Reply-To: <506315.rc3033120133@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.rc3033120133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3033459439
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,300 @@
> [...]
> +  meta = {
> +    description = "Open Source Inventory Management System";
> +    homepage = "https://inventree.org/";
> +    changelog = "https://github.com/inventree/inventree/releases/tag/${src.tag}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "inventree";
> +    maintainers = with lib.maintainers; [ kurogeek ];

No
