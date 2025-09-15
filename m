From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagdrc: init at 0.1.1
Date: Mon, 15 Sep 2025 06:52:18 +0000
Message-ID: <443017.rc2348033768@nixpkgs.nixlore.dev>
In-Reply-To: <443017.patch.d20cfa8f5f4b@nixpkgs.nixlore.dev>
References: <443017@nixpkgs.nixlore.dev> <443017.patch.d20cfa8f5f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443017#discussion_r2348033768
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "audio compressor plugin created with JUCE";
> +    homepage = "https://github.com/BillyDM/CTAGDRC";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ magnetophon ];
> +    mainProgram = "CTAGDRC";
> +    platforms = platforms.all;

```suggestion
    platforms = lib.platforms.all;
```
