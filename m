From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootvine: init at 0.1.3
Date: Tue, 10 Nov 2026 13:34:20 +0000
Message-ID: <576720.rc4525472774@nixpkgs.nixlore.dev>
In-Reply-To: <576720.patch.d297e826571a@nixpkgs.nixlore.dev>
References: <576720@nixpkgs.nixlore.dev> <576720.patch.d297e826571a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576720#discussion_r4525472774
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Boot animation showing stages of systemd as a tree";
> +    homepage = "https://codeberg.org/wvhulle/bootvine";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://codeberg.org/wvhulle/bootvine";
    changelog = "https://codeberg.org/wvhulle/bootvine/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
```
