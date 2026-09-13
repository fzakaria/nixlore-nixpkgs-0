From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sun, 13 Sep 2026 04:04:33 +0000
Message-ID: <559250.rc3998677358@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3998677358
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
> @@ -0,0 +1,105 @@
> [...]
> +  maxCore=$(wheel max-core "$maxVersion" \
> +    "max_core-$maxVersion-py3-none-$wheelTag.whl")
> +  mojo=$(wheel mojo "$version" \
> +    "mojo-$version-py3-none-$wheelTag.whl")
> +  mojoCompiler=$(wheel mojo-compiler "$version" \
> +    "mojo_compiler-$version-py3-none-$wheelTag.whl")
> +  mojoLldbLibs=$(wheel mojo-lldb-libs "$version" \
> +    "mojo_lldb_libs-$version-py3-none-$wheelTag.whl")

I accidentally removed this line in the previous patch:

```suggestion
    "mojo_lldb_libs-$version-py3-none-$wheelTag.whl")
  systemJson=$(jq --null-input --compact-output \
```
