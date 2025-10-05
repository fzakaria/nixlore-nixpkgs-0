From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pystack: init at 1.5.1
Date: Sun, 05 Oct 2025 15:32:35 +0000
Message-ID: <448885.rc2404537078@nixpkgs.nixlore.dev>
In-Reply-To: <448885.rc2404535258@nixpkgs.nixlore.dev>
References: <448885@nixpkgs.nixlore.dev> <448885.rc2404535258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448885#discussion_r2404537078
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pystack/package.nix b/pkgs/by-name/py/pystack/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = {
> +    description = "Print the stack trace of a running Python process, or of a Python core dump";
> +    homepage = "https://bloomberg.github.io/pystack/";
> +    downloadPage = "https://github.com/bloomberg/pystack";
> +    changelog = "https://github.com/bloomberg/pystack/releases/tag/${src.tag}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ kpbaks ];
> +    platforms = lib.platforms.unix;

Is the ELF format Linux only? I know MacOS uses Mach-O, but what about other unixes?
