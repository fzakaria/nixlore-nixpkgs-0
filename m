From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ds4u: Init at 0.1.1
Date: Tue, 09 Jun 2026 21:05:52 +0000
Message-ID: <514236.rc3383845998@nixpkgs.nixlore.dev>
In-Reply-To: <514236.patch.7fd1d452c6be@nixpkgs.nixlore.dev>
References: <514236@nixpkgs.nixlore.dev> <514236.patch.7fd1d452c6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514236#discussion_r3383845998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/ds4u/package.nix b/pkgs/by-name/ds/ds4u/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  version = "0.0.2";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitea {
> +    domain = "git.yokai.digital";
> +    owner = "deadYokai";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
