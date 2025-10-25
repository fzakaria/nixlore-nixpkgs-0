From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenspect: init at 1.0.2
Date: Sat, 25 Oct 2025 09:09:34 +0000
Message-ID: <453585.rc2462681972@nixpkgs.nixlore.dev>
In-Reply-To: <453585.patch.b2155863011a@nixpkgs.nixlore.dev>
References: <453585@nixpkgs.nixlore.dev> <453585.patch.b2155863011a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453585#discussion_r2462681972
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lenspect/package.nix b/pkgs/by-name/le/lenspect/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "1.0.1";
> +  pyproject = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "vmkspv";
> +    repo = "lenspect";
> +    tag = "v${version}";
> +    sha256 = "sha256-p0QVQK4uengvqq/iyanqN9WT/zkgyL/q/gV4K91VA48=";

```suggestion
    hash = "sha256-p0QVQK4uengvqq/iyanqN9WT/zkgyL/q/gV4K91VA48=";
```
