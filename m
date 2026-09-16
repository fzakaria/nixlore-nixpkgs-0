From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 08:34:12 +0000
Message-ID: <558704.rc4024054434@nixpkgs.nixlore.dev>
In-Reply-To: <558704.rc4023840857@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.rc4023840857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4024054434
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilihud/package.nix b/pkgs/by-name/bi/bilihud/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "bilihud"
> +    "blivedm"
> +    "bilihud.platform.layer_shell"
> +    "PyQt6.QtMultimedia"
> +    "PyQt6.QtSvg"

Right, those come from the `pyqt6` dependency rather than this package. Removed them.
