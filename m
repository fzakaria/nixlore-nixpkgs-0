From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grok-cli: init at 0.0.33
Date: Sun, 26 Oct 2025 07:16:27 +0000
Message-ID: <455196.rc2463230575@nixpkgs.nixlore.dev>
In-Reply-To: <455196.patch.7f7f46cedd1a@nixpkgs.nixlore.dev>
References: <455196@nixpkgs.nixlore.dev> <455196.patch.7f7f46cedd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455196#discussion_r2463230575
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grok-cli/package.nix b/pkgs/by-name/gr/grok-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "AI agent CLI powered by Grok";
> +    homepage = "https://github.com/superagent-ai/grok-cli";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.madebydamo ];
> +    mainProgram = "grok";
> +    platforms = platforms.all;
> +  };

nitpick, see: https://github.com/NixOS/nixpkgs/issues/387072

```suggestion
  meta = {
    description = "AI agent CLI powered by Grok";
    homepage = "https://github.com/superagent-ai/grok-cli";
    license = lib.licenses.mit;
    maintainers = with lib; [ maintainers.madebydamo ];
    mainProgram = "grok";
    platforms = lib.platforms.all;
  };
```
