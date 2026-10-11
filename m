From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 16:12:50 +0000
Message-ID: <572812.rc4242264087@nixpkgs.nixlore.dev>
In-Reply-To: <572812.rc4242160628@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev> <572812.rc4242160628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812#discussion_r4242264087
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -35,7 +35,11 @@ assertExecutable() {
>  # --append-flags ARGS    : append the whitespace-separated list of arguments ARGS to the invocation of the executable
>  
>  # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
> -# --suffix
> +# --suffix                          (VAL must not introduce an empty segment, e.g. a
> +#                                   leading/trailing/doubled SEP, see GHSA-p7v3-pr2c-8584)

Not yet public, I'm most likely going to open it next week. I wanted to wait a bit after the staging merge to see if I missed some packages in the fixes.
