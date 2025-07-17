From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 16:14:26 +0000
Message-ID: <425607.rc2213772874@nixpkgs.nixlore.dev>
In-Reply-To: <425607.patch.184593c9c413@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.patch.184593c9c413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2213772874
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  sourceRoot = "Kiro";
> +  patchVSCodePath = true;
> +
> +  tests = { };
> +  updateScript = null;
> +
> +  meta = {
> +    description = "The AI IDE for prototype to production built on VSCode";

```suggestion
    description = "AI IDE for prototype to production built on VSCode";
```
You shouldn't start the description with a definite or indefinite article as per the [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:~:text=Not%20start%20with%20the%20definite%20or%20an%20indefinite%20article.).
