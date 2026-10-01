From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vara: init at 0.1.260926
Date: Thu, 01 Oct 2026 16:17:37 +0000
Message-ID: <569047.rc4157762784@nixpkgs.nixlore.dev>
In-Reply-To: <569047.patch.9db43f8f99b0@nixpkgs.nixlore.dev>
References: <569047@nixpkgs.nixlore.dev> <569047.patch.9db43f8f99b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569047#discussion_r4157762784
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vara/package.nix b/pkgs/by-name/va/vara/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    description = "Minimalist digital painting";
> +    mainProgram = "vara";
> +    homepage = "https://nandakumar.co.in/software/vara/";
> +    license = lib.licenses.gpl3Only;

if you're adding a new package, it should have a maintainer, you should probably add yourself (this should be a separate commit like `maintainers: add nandedamana`)
