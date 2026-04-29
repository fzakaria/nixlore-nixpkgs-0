From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 00:59:41 +0000
Message-ID: <514568.rc3158069664@nixpkgs.nixlore.dev>
In-Reply-To: <514568.r4193471878@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.r4193471878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158069664
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
> @@ -81,7 +81,7 @@
>    meta = {
>      description = "Language Server Protocol and VS Code Extension for Coq";
>      homepage = "https://github.com/ejgallego/coq-lsp";
> -    changelog = "https://github.com/ejgallego/coq-lsp/blob/${defaultVersion}/CHANGES.md";
> +    changelog = "https://github.com/rocq-community/rocq-lsp/blob/0.2.5+9.1/CHANGES.md";

```suggestion
    changelog = "https://github.com/rocq-community/rocq-lsp/blob/${defaultVersion}/CHANGES.md";
```
