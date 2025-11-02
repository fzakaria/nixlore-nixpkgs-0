From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Sun, 02 Nov 2025 13:35:56 +0000
Message-ID: <455919.rc2484818395@nixpkgs.nixlore.dev>
In-Reply-To: <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.patch.67e64ebc5d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2484818395
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -27,10 +32,17 @@ stdenv.mkDerivation rec {
> [...]
> +    ./clap-option.diff
> +  ];
> +
>    postPatch = ''
>      # see https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991747333
>      export XDG_DOCUMENTS_DIR=$(mktemp -d)
>  
> +    # see https://github.com/surge-synthesizer/surge/commit/a4e2a65800fa3336a8ba32c6b2ea03adf0a6b3b6

What is this comment exactly trying to explain? Also, is it related to the cmake 4 issues? If so, a (better) comment should be part of the previous commit.
