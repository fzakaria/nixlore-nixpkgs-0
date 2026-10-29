From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] visidata: 3.4 -> 3.5, fix tests, build man pages
Date: Thu, 29 Oct 2026 10:57:10 +0000
Message-ID: <580408.rc4411480599@nixpkgs.nixlore.dev>
In-Reply-To: <580408.patch.2f1c0c9b76e2@nixpkgs.nixlore.dev>
References: <580408@nixpkgs.nixlore.dev> <580408.patch.2f1c0c9b76e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580408#discussion_r4411480599
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
> @@ -3,33 +3,48 @@
> [...]
>    xclip,
> +  glibcLocales,
>  
>    # tests
>    versionCheckHook,
>  
>    withPcap ? true,
> +  # tabula-py pulls in openjdk (~900 MB) for the pdf-tables loader only

```suggestion
  # tabula-py pulls in openjdk
```
