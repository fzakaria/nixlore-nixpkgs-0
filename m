From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 5.0.0 -> 5.1.0
Date: Thu, 11 Dec 2025 13:03:18 +0000
Message-ID: <464424.rc2610508168@nixpkgs.nixlore.dev>
In-Reply-To: <464424.patch.e4bbf31c6ad1@nixpkgs.nixlore.dev>
References: <464424@nixpkgs.nixlore.dev> <464424.patch.e4bbf31c6ad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464424#discussion_r2610508168
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -87,19 +87,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          suffix = "linux-x86_64.deb";
> -        hash = "sha256-ZsppON33jnn52eoVtCX7gyWy7lLlRRrhzvOz7reCP4Q=";
> +        hash = "sha256-tCuOhThuyIcjJJyIpbpK+3eTCfrQMsIiNt3jZxYL5pU=";
>        };
>        "x86_64-darwin" = fetchArtifact {
>          suffix = "macos-universal.dmg";
> -        hash = "sha256-OMgDMWBsG/Powfti4ObeZfWFir8KzCbzi8ujV6Y967s=";
> +        hash = "sha256-b+4IeZNWgU5psqDN4F1VDvF6nSf5B7i9XG1GdOTswYU=";

```console
error: hash mismatch in fixed-output derivation '/nix/store/ba5ggg7hqwbchq9fi7x46npzxkglmkiz-Spotube-5.1.0-macos-universal.dmg.drv':
         specified: sha256-b+4IeZNWgU5psqDN4F1VDvF6nSf5B7i9XG1GdOTswYU=
            got:    sha256-OqFlyv9sR7yG5GqkZjfFb0xMzDeRNNzJOBap7Pa2etw=
```

Any idea why it is different, did they recreate this artifact?
