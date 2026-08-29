From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Sat, 29 Aug 2026 15:36:48 +0000
Message-ID: <553381.rc3886968446@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3886968446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    mainProgram = "kirocrew";
> +    # Matches the platforms supported by kiro-cli, the only ACP provider Kiro
> +    # Crew can use to reach an LLM.
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      # x86_64-darwin not supported by kiro-cli

```suggestion
```
we also dropped support for it.
