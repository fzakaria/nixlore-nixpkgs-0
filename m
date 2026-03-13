From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snake: init at 0.1.0
Date: Fri, 13 Mar 2026 22:39:50 +0000
Message-ID: <499637.rc2934073211@nixpkgs.nixlore.dev>
In-Reply-To: <499637.patch.0b6a16c4f0fb@nixpkgs.nixlore.dev>
References: <499637@nixpkgs.nixlore.dev> <499637.patch.0b6a16c4f0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499637#discussion_r2934073211
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snake/package.nix b/pkgs/by-name/sn/snake/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "snake";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "imApeki";
> +    repo = "snake";
> +    tag = "v${version}";
> +    hash = "sha256-K334XuyOA6bQ10gNW56dWYRxLkfwj2wcx0Cue8tNd/U=";

It seems that the tag hash has changed
```suggestion
    hash = "sha256-YvG8JgPBzHb2mViRZWY6TVXPtejKYYAhTELg2ZmFg2U=";
```
