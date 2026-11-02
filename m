From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-recording: fix test failure
Date: Mon, 02 Nov 2026 18:27:50 +0000
Message-ID: <581988.rc4446181717@nixpkgs.nixlore.dev>
In-Reply-To: <581988.rc4445847071@nixpkgs.nixlore.dev>
References: <581988@nixpkgs.nixlore.dev> <581988.rc4445847071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581988#discussion_r4446181717
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
> @@ -26,6 +27,17 @@ buildPythonPackage rec {
>      hash = "sha256-S++MnI0GgpQxS6kFkt05kcE4JMW7jyFjJ3o7DhfYoVA=";
>    };
>  
> +  patches = [
> +    # fixes test_pytest_vcr_incompatibility test

Can't check right now, but I thought the offending line changed in the patch was something related to importing some vcr module.
I'm not quite sure how that relates to a pluggy update, but it seems plausible.
