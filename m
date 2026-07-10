From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Fri, 10 Jul 2026 13:15:21 +0000
Message-ID: <531637.rc3559177703@nixpkgs.nixlore.dev>
In-Reply-To: <531637.patch.4f1e2927d6ec@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev> <531637.patch.4f1e2927d6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#discussion_r3559177703
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
> @@ -8,29 +8,41 @@
> [...]
> +        ];
> +      };
> +      registry = {
> +        rev = "694f4e0ff33369796b1aaf52a5d11e3128003299";
> +        hash = "sha256-Cj158kkb8jr9t5mMmMcelkwRzkvmfV1sdG+LVFytLPM=";
> +      };
> +      repoCacheFODHashes = {
> +        x86_64-linux = "sha256-tTlUP8DcSS2lemXtDIu4QTcvi65PAM0FaU5i8XCKY7Q=";

```suggestion
        x86_64-linux = "sha256-ooofaA8Ckxyaxs7nd/ZvEtwpm9Zefa6Pc1JF7grGkjE=";
```
