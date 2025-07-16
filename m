From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen-studio: init at 0.3.0
Date: Wed, 16 Jul 2025 05:55:26 +0000
Message-ID: <425609.rc2209313558@nixpkgs.nixlore.dev>
In-Reply-To: <425609.patch.759eb5d4a946@nixpkgs.nixlore.dev>
References: <425609@nixpkgs.nixlore.dev> <425609.patch.759eb5d4a946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425609#discussion_r2209313558
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutgen-studio/package.nix b/pkgs/by-name/lu/lutgen-studio/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ozwaldorf";
> +    repo = "lutgen-rs";
> +    tag = "lutgen-studio-v${version}";
> +    hash = "sha256-ViL40kif/AI/5/WX6VjUrqQc9KABEIX9AH27L+uLMVk=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
Was necessary for backports to 24.11, which has already reached it's EOL
