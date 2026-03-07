From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Sat, 07 Mar 2026 16:20:07 +0000
Message-ID: <476203.rc2900000645@nixpkgs.nixlore.dev>
In-Reply-To: <476203.rc2657694672@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev> <476203.rc2657694672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#discussion_r2900000645
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd/libexec_path.diff b/pkgs/by-name/op/opensmtpd/libexec_path.diff
> @@ -0,0 +1,12 @@
> [...]
> +index 2c78868c..4b29744d 100644
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -70,6 +70,7 @@ AS_CASE(["$host"],
> + 			supported by bsd-setproctitle.c])
> + ],
> + 	[*-*-linux* | *-gnu* | *-k*bsd*-gnu*], [
> ++		pkglibexecdir="$libexecdir/smtpd"

Sorry, I must had brain fog back in Jan, now I understand your concern and indeed the work on `opensmtpd` is not needed, I'm dropping the commit.
