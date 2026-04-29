From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 00:58:27 +0000
Message-ID: <514568.rc3158067184@nixpkgs.nixlore.dev>
In-Reply-To: <514568.r4193471878@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.r4193471878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158067184
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
> @@ -85,7 +85,7 @@ mixRelease rec {
>  
>    meta = {
>      homepage = "https://github.com/elixir-lang/expert";
> -    changelog = "https://github.com/elixir-lang/expert/blob/v${version}/CHANGELOG.md";
> +    changelog = "https://github.com/expert-lsp/expert/blob/v0.1.1/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/expert-lsp/expert/blob/v${version}/CHANGELOG.md";
```
