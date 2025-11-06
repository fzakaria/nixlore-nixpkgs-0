From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 06 Nov 2025 03:09:57 +0000
Message-ID: <452306.rc2496981785@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2496560165@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2496560165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2496981785
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -44,7 +44,7 @@ while (( "$n" < "$nParams" )); do
> 
>      case "$p" in
>          -[cSEM] | -MM) dontLink=1 ;;
> -        -cc1) cc1=1 ;;
> +        -cc1 | -fc1 ) cc1=1 ;;

Nah, I just didn't know. Now that `git blame` will point to this commit, it'll also point to this review.
