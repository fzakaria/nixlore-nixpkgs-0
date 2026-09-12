From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:26:01 +0000
Message-ID: <559250.rc3996490637@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996490637
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/update.sh b/pkgs/by-name/mo/mojo-bin/update.sh
> @@ -0,0 +1,93 @@
> [...]
> +  '{
> +    $version,
> +    $mblackVersion,
> +    $maxVersion,
> +    common: { $maxMojoLibs, $mojoCompilerMojoLibs, $mblack },
> +    systems: {
> +      "x86_64-linux": $x86_64Linux,
> +      "aarch64-linux": $aarch64Linux

Generate JSON for Darwin.

```suggestion
      "aarch64-linux": $aarch64Linux,
      "aarch64-darwin": $aarch64Darwin
```
