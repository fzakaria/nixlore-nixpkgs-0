From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: test fixes
Date: Wed, 24 Jun 2026 22:13:02 +0000
Message-ID: <535077.rc3470622830@nixpkgs.nixlore.dev>
In-Reply-To: <535077.rc3470463426@nixpkgs.nixlore.dev>
References: <535077@nixpkgs.nixlore.dev> <535077.rc3470463426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535077#discussion_r3470622830
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -244,6 +246,8 @@ buildPythonPackage (finalAttrs: {
>      "test_transcribe_long"
>      "test_transcribe_long_no_batch"
>      "test_vgg7"
> +    # Downloads very large model every time
> +    "test_xlm_roberta_large"

I rewrote the comment to explain the situation on Hydra vs. non-Hydra
