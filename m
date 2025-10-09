From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipal: init at 3.4.0
Date: Thu, 09 Oct 2025 20:26:53 +0000
Message-ID: <450234.rc2417880643@nixpkgs.nixlore.dev>
In-Reply-To: <450234.patch.613040482bb0@nixpkgs.nixlore.dev>
References: <450234@nixpkgs.nixlore.dev> <450234.patch.613040482bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450234#discussion_r2417880643
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipal/package.nix b/pkgs/by-name/pi/pipal/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "pipal";
> +  version = "3.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "digininja";
> +    repo = "pipal";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-t513Mn+62hN1K5r6Ppe2kA46YUHGYqyY5/SCRNn/8I0="; # fix with real hash

```suggestion
    hash = "sha256-t513Mn+62hN1K5r6Ppe2kA46YUHGYqyY5/SCRNn/8I0="; # fix with real hash
```
