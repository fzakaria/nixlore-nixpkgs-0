From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:27:11 +0000
Message-ID: <559250.rc3996497522@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996497522
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
> @@ -0,0 +1,93 @@
> [...]
> +  --arg version "$version" \
> +  --arg mblackVersion "$mblackVersion" \
> +  --arg maxVersion "$maxVersion" \
> +  --argjson maxMojoLibs "$maxMojoLibs" \
> +  --argjson mojoCompilerMojoLibs "$mojoCompilerMojoLibs" \
> +  --argjson mblack "$mblack" \
> +  --argjson x86_64Linux "$x86_64Linux" \
> +  --argjson aarch64Linux "$aarch64Linux" \

Generate JSON for Darwin as well.

```suggestion
  --argjson aarch64Linux "$aarch64Linux" \
  --argjson aarch64Darwin "$aarch64Darwin" \
```
