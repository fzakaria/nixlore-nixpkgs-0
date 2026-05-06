From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Wed, 06 May 2026 23:43:17 +0000
Message-ID: <486412.rc3198156076@nixpkgs.nixlore.dev>
In-Reply-To: <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.patch.8d6269a73cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r3198156076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  version = "7.1.6";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "afkarxyz";
> +    repo = "SpotiFLAC";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-qpa2M/MEzR+nQiLAeI+mTaaLQVVQA236ChNZMqXksk8=";

```suggestion
    hash = "sha256-iQBJS2IsOzamC1plkd9BGbSajY9UpomaXMJRJgQ36t4=";
```

you must update the hash when updating the version.
