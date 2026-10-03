From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sat, 03 Oct 2026 18:15:35 +0000
Message-ID: <551713.rc4174285136@nixpkgs.nixlore.dev>
In-Reply-To: <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev> <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4174285136
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -1,49 +1,246 @@
> [...]
> +  };
>  
>    meta = {
>      description = "Desktop application for ChatGPT";
> -    homepage = "https://openai.com/chatgpt/desktop/";
> -    changelog = "https://help.openai.com/en/articles/9703738-macos-app-release-notes";
> +    homepage = "https://developers.openai.com/codex/app";
> +    changelog = "https://learn.chatgpt.com/docs/changelog";

```suggestion
    changelog = "https://learn.chatgpt.com/docs/changelog?type=codex-app";
```
