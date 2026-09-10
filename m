From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-blackbox-tools: unstable-2021-04-22 -> 9.0.0
Date: Thu, 10 Sep 2026 21:30:28 +0000
Message-ID: <561114.rc3983670427@nixpkgs.nixlore.dev>
In-Reply-To: <561114.patch.825d6b38a90c@nixpkgs.nixlore.dev>
References: <561114@nixpkgs.nixlore.dev> <561114.patch.825d6b38a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561114#discussion_r3983670427
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-blackbox-tools/package.nix b/pkgs/by-name/in/inav-blackbox-tools/package.nix
> @@ -2,22 +2,30 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "iNavFlight";
>      repo = "blackbox-tools";
> -    rev = "0109e2fb9b44d593e60bca4cef4098d83c55c373";
> -    sha256 = "1rdlw74dqq0hahnka2w2pgvs172vway2x6v8byxl2s773l22k4ln";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-AWlf7Tfi2rwtvZB8xCCjzUvblhwDsgUB357VyCfTdUo=";
> +    leaveDotGit = true;

this is famously not reproducible, why is this needed
