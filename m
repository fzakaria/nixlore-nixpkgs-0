From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: init at 0.3.4
Date: Thu, 14 Aug 2025 06:40:11 +0000
Message-ID: <432759.rc2275627201@nixpkgs.nixlore.dev>
In-Reply-To: <432759.patch.31a558c5f096@nixpkgs.nixlore.dev>
References: <432759@nixpkgs.nixlore.dev> <432759.patch.31a558c5f096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432759#discussion_r2275627201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  passthru.updateScript = [
> +    ./update-asset.sh
> +    "${owner}/${repo}"
> +    "${asset}"
> +  ];
> +
> +  meta = {
> +    description = "An open-source AI agent that brings the power of Gemini directly into your terminal";

```suggestion
    description = "AI agent that brings the power of Gemini directly into your terminal";
```
