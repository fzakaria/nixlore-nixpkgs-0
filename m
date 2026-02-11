From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzpad: init at 2.05.00
Date: Wed, 11 Feb 2026 18:08:06 +0000
Message-ID: <478258.rc2794732581@nixpkgs.nixlore.dev>
In-Reply-To: <478258.patch.b8dcec81da69@nixpkgs.nixlore.dev>
References: <478258@nixpkgs.nixlore.dev> <478258.patch.b8dcec81da69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478258#discussion_r2794732581
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzpad/package.nix b/pkgs/by-name/fu/fuzpad/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/fuzpad \
> +      --prefix PATH : "${wrapperPath}"
> +  '';
> +
> +  meta = {
> +    description = "Minimalistic note taking solution powered by fzf";
> +    homepage = "https://github.com/JianZcar/FuzPad";

```suggestion
    homepage = "https://github.com/JianZcar/FuzPad";
    changelog = "https://github.com/JianZcar/FuzPad/releases/tag/${finalAttrs.version}";    
```
