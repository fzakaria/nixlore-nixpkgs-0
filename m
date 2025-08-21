From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxx: init at unstable-2025-08-19
Date: Thu, 21 Aug 2025 12:28:34 +0000
Message-ID: <435546.rc2290906555@nixpkgs.nixlore.dev>
In-Reply-To: <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
References: <435546@nixpkgs.nixlore.dev> <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435546#discussion_r2290906555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/doxx/default.nix b/pkgs/tools/text/doxx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Terminal-native .docx viewer with TUI, search, table rendering, and export";
> +    homepage = "https://github.com/bgreenwell/doxx";
> +    license = licenses.mit;
> +    mainProgram = "doxx";
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ jonochang ];

```suggestion
  meta = {
    description = "Terminal-native .docx viewer with TUI, search, table rendering, and export";
    homepage = "https://github.com/bgreenwell/doxx";
    license = lib.licenses.mit;
    mainProgram = "doxx";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ jonochang ];
```
with lib; is outdate
