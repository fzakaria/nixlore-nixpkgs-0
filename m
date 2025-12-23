From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: support nonstandard SDK versions
Date: Tue, 23 Dec 2025 08:00:45 +0000
Message-ID: <473517.rc2642314573@nixpkgs.nixlore.dev>
In-Reply-To: <473517.patch.03d6e4bc46ad@nixpkgs.nixlore.dev>
References: <473517@nixpkgs.nixlore.dev> <473517.patch.03d6e4bc46ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473517#discussion_r2642314573
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -181,15 +187,11 @@ pkgs.mkShell rec {
>              "extras;google;gcm"
>            )
>  
> -          for x in $(seq ${toString firstSdk} ${toString latestSdk}); do
> -            if [ $x -ne 34 ]; then
> -              # FIXME couldn't find platforms;android-34, even though it's in the correct directory!! sdkmanager's bug?!

Here's a good example of Google "magically" fixing this problem with a previous SDK for us. I tested deleting this, and there's no problem getting rid of it now
