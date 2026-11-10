From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miasma: use system aws-lc
Date: Tue, 10 Nov 2026 05:03:41 +0000
Message-ID: <585833.rc4521315785@nixpkgs.nixlore.dev>
In-Reply-To: <585833.rc4520903556@nixpkgs.nixlore.dev>
References: <585833@nixpkgs.nixlore.dev> <585833.rc4520903556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585833#discussion_r4521315785
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miasma/package.nix b/pkgs/by-name/mi/miasma/package.nix
> @@ -4,12 +4,11 @@
>    nix-update-script,
>    rustPlatform,
>    versionCheckHook,
> -

I recommend you to switch to `nixfmt` as specified in [RFC 166](https://github.com/NixOS/rfcs/pull/166).
