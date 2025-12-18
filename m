From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 01:48:02 +0000
Message-ID: <471851.rc2629204111@nixpkgs.nixlore.dev>
In-Reply-To: <471851.patch.fc180191def1@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.patch.fc180191def1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2629204111
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -124,10 +124,10 @@ tryHashedMirrors() {
>  # URL list may contain ?. No glob expansion for that, please
>  set -o noglob
>  
> -urls2=
> -for url in $urls; do
> +urlsResolved=()

I was initially confused by `` fetchurl: builder.sh: handle `urls` as a Bash array ``'s message. The line wrapping makes it look like the commit is about `` use __structuredAttrs = true and pass curlOptsList directly") ``, however that is a fragment of the referenced commit's summary.

Maybe wrapping it as:

> Clean up leftover for commit cd13136f036deb139311bbbb1d18544af42eec24
> ("fetchurl: use __structuredAttrs = true and pass curlOptsList directly")

would be clearer?
