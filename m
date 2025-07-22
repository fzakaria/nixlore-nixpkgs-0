From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feather-tk: init at 0.3.0
Date: Tue, 22 Jul 2025 11:49:11 +0000
Message-ID: <427417.rc2222276066@nixpkgs.nixlore.dev>
In-Reply-To: <427417.patch.88b5a752cf45@nixpkgs.nixlore.dev>
References: <427417@nixpkgs.nixlore.dev> <427417.patch.88b5a752cf45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427417#discussion_r2222276066
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  pname = "feather-tk";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "darbyjohnston";
> +    repo = "feather-tk";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-776V1nMsAatGkYNBq7QFRX28cI3/NU/2YRSbhfezr0g=";

```suggestion
    hash = "sha256-776V1nMsAatGkYNBq7QFRX28cI3/NU/2YRSbhfezr0g=";
```
