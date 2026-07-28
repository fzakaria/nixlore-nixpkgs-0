From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphify: 0.4.23 -> 0.9.28
Date: Tue, 28 Jul 2026 21:01:46 +0000
Message-ID: <546600.rc3669161426@nixpkgs.nixlore.dev>
In-Reply-To: <546600.patch.2a0a9dff4087@nixpkgs.nixlore.dev>
References: <546600@nixpkgs.nixlore.dev> <546600.patch.2a0a9dff4087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546600#discussion_r3669161426
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
> @@ -82,11 +114,21 @@ python3Packages.buildPythonApplication rec {
> [...]
>    meta = {
>      description = "AI coding assistant skill. Turn any folder of code, docs, papers, images, or videos into a queryable knowledge graph.";
> -    homepage = "https://github.com/safishamsi/graphify";
> -    changelog = "https://github.com/safishamsi/graphify/blob/${src.rev}/CHANGELOG.md";
> -    license = lib.licenses.mit;
> +    homepage = "https://github.com/Graphify-Labs/graphify";
> +    changelog = "https://github.com/Graphify-Labs/graphify/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.asl20;

the git repo refferences two licenses.
```suggestion
    license = with lib.licenses; [ asl20 mit ];
```
