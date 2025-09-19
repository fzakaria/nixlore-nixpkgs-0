From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxai: init at 1.1.1
Date: Fri, 19 Sep 2025 22:27:18 +0000
Message-ID: <444178.rc2364676209@nixpkgs.nixlore.dev>
In-Reply-To: <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
References: <444178@nixpkgs.nixlore.dev> <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444178#discussion_r2364676209
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doInstallCheck = true;
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "AI-Powered, Non-Intrusive Terminal Assistant";

```suggestion
    description = "AI-Powered, Non-Intrusive Terminal Assistant";
    homepage = "https://github.com/alvinunreal/tmuxai";
```
Final request. Other than that, LGTM.
