From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composia: init at 0.4.0
Date: Wed, 13 May 2026 14:25:07 +0000
Message-ID: <515061.rc3235030924@nixpkgs.nixlore.dev>
In-Reply-To: <515061.rc3231675103@nixpkgs.nixlore.dev>
References: <515061@nixpkgs.nixlore.dev> <515061.rc3231675103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515061#discussion_r3235030924
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composia/package.nix b/pkgs/by-name/co/composia/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "composia";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-h5Smj0C+6ysO8Iwh0owkdo0FCkBgkKlxpBlCdMftkhw=";
> +  };
> +
> +  vendorHash = "sha256-mLhKepFDJSaaRL1HV+Uf3gcFPS/YZrHL8z8Qw3zd6es=";
> +
> +  subPackages = "cmd/composia cmd/composia-controller cmd/composia-agent";

Interesting, seems like you've found a new never-before reported problem! I've opened an issue for it: #519801. You're welcome to make a PR if you'd like, but unfortunately I won't be able to give a review as I haven't the faintest idea how those internals work.
