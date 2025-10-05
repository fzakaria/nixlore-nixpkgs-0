From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pystack: init at 1.5.1
Date: Sun, 05 Oct 2025 15:27:48 +0000
Message-ID: <448885.rc2404535258@nixpkgs.nixlore.dev>
In-Reply-To: <448885.patch.a372045ffe97@nixpkgs.nixlore.dev>
References: <448885@nixpkgs.nixlore.dev> <448885.patch.a372045ffe97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448885#discussion_r2404535258
X-GitHub-Login: acid-bong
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

```suggestion
    platforms = lib.platforms.linux;
```
https://github.com/bloomberg/pystack/tree/main?tab=readme-ov-file#what-platforms-are-supported
