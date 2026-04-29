From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 00:57:34 +0000
Message-ID: <514568.rc3158065216@nixpkgs.nixlore.dev>
In-Reply-To: <514568.r4193471878@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.r4193471878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158065216
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
> @@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
>        Command line Git is required.
>      '';
>      homepage = "https://www.syntevo.com/smartgit/";
> -    changelog = "https://www.syntevo.com/smartgit/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
> +    changelog = "https://www.smartgit.dev/changelogs/changelog-24.1.txt";

```suggestion
    changelog = "https://www.smartgit.dev/changelogs/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
```
