From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceccomp: init at 3.5
Date: Wed, 25 Mar 2026 22:18:34 +0000
Message-ID: <462592.rc2991397714@nixpkgs.nixlore.dev>
In-Reply-To: <462592.patch.9a070cea0c93@nixpkgs.nixlore.dev>
References: <462592@nixpkgs.nixlore.dev> <462592.patch.9a070cea0c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462592#discussion_r2991397714
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceccomp/package.nix b/pkgs/by-name/ce/ceccomp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    runHook postConfigure
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "A tool to analyze seccomp filters like `seccomp-tools` but in C";

```suggestion
    description = "Tool to analyze seccomp filters like `seccomp-tools` but in C";
```
