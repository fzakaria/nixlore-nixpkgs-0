From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Wed, 27 May 2026 23:02:45 +0000
Message-ID: <518374.rc3314322742@nixpkgs.nixlore.dev>
In-Reply-To: <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3314322742
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  mvnHash = "sha256-ekSgGKY3OMFAEM3bNByBXrU3tpbDcbJ0fmCTRz7NIkA=";
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [
    makeWrapper
    stripJavaArchivesHook
  ];
```

Makes the jar more reproducible
