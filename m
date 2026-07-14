From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetro-tui: init at 3.6.1
Date: Tue, 14 Jul 2026 20:24:32 +0000
Message-ID: <541695.rc3582377063@nixpkgs.nixlore.dev>
In-Reply-To: <541695.patch.3fb03118994a@nixpkgs.nixlore.dev>
References: <541695@nixpkgs.nixlore.dev> <541695.patch.3fb03118994a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541695#discussion_r3582377063
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "tetro-tui";
> +  version = "3.6.1";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Strophox";
> +    repo = pname;

```suggestion
    repo = "tetro-tui";
```

`repo = pname` is an antipattern, see https://github.com/NixOS/nixpkgs/issues/277994 and https://github.com/nix-community/nixpkgs-lint/issues/21.
