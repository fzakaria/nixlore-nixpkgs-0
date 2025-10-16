From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 12:47:52 +0000
Message-ID: <452481.rc2435786123@nixpkgs.nixlore.dev>
In-Reply-To: <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev> <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481#discussion_r2435786123
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/manipuladordedados/tocaia";
> +    changelog = "https://github.com/manipuladordedados/tocaia/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ manipuladordedados ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with maintainers; [ manipuladordedados ];
> +    platforms = platforms.unix;

```suggestion
```

Seems to be leftover from past commits.
