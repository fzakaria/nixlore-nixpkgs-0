From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twilio: fix tests on Python 3.14
Date: Tue, 26 May 2026 16:40:07 +0000
Message-ID: <524031.rc3305376728@nixpkgs.nixlore.dev>
In-Reply-To: <524031.patch.4030b9e48f85@nixpkgs.nixlore.dev>
References: <524031@nixpkgs.nixlore.dev> <524031.patch.4030b9e48f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524031#discussion_r3305376728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
> @@ -29,6 +29,13 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-WLgx8kAHfLf7BHhu4A7b4gI3pB7WODb/CPV1qw7oNXM=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/twilio/twilio-python/commit/62378b10ea8124435fbaf8c70f4c77f36f79ab7f.patch";

Since this is an open PR, we must vendor it and please link https://github.com/twilio/twilio-python/pull/919 via a comment.
