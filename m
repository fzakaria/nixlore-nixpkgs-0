From: "ytausch" <ytausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffle: init at 0.5.5
Date: Tue, 06 Oct 2026 14:09:16 +0000
Message-ID: <563908.rc4196301012@nixpkgs.nixlore.dev>
In-Reply-To: <563908.rc4196019652@nixpkgs.nixlore.dev>
References: <563908@nixpkgs.nixlore.dev> <563908.rc4196019652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563908#discussion_r4196301012
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffle/package.nix b/pkgs/by-name/di/diffle/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +    versionCheckHook
> +  ];
> +
> +  # The test suite builds real repositories with `git` and drives `diffle pr`
> +  # against a stub `gh` it puts on `PATH` itself.

I removed some. Let me know if you still think it's too much. As a nix newbie, I find the remaining ones quite helpful.
