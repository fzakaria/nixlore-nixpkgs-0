From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimodem: modernize
Date: Mon, 09 Nov 2026 09:42:18 +0000
Message-ID: <584947.rc4511323645@nixpkgs.nixlore.dev>
In-Reply-To: <584947.rc4506647790@nixpkgs.nixlore.dev>
References: <584947@nixpkgs.nixlore.dev> <584947.rc4506647790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584947#discussion_r4511323645
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimodem/package.nix b/pkgs/by-name/mi/minimodem/package.nix
> @@ -6,45 +6,38 @@
> [...]
>    pname = "minimodem";
>  
>    src = fetchFromGitHub {
>      owner = "kamalmostafa";
>      repo = "minimodem";
> -    rev = "${pname}-${version}";
> -    sha256 = "1b5xy36fjcp7vkp115dpx4mlmqg2fc7xvxdy648fb8im953bw7ql";
> +    rev = "minimodem-${finalAttrs.version}";

oops, i meant to do that and then it got lost in the other changes. Thanks, done
