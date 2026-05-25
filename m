From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twilio: fix tests on Python 3.14
Date: Mon, 25 May 2026 18:41:05 +0000
Message-ID: <524031.rc3299541505@nixpkgs.nixlore.dev>
In-Reply-To: <524031.patch.4030b9e48f85@nixpkgs.nixlore.dev>
References: <524031@nixpkgs.nixlore.dev> <524031.patch.4030b9e48f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524031#discussion_r3299541505
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
> @@ -41,12 +43,14 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    nativeCheckInputs = [
> -    aiounittest

Pulling in https://github.com/twilio/twilio-python/pull/919/changes/62378b10ea8124435fbaf8c70f4c77f36f79ab7f  remove `aiounittest`.
