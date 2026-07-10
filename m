From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composia: init at 0.4.0
Date: Fri, 10 Jul 2026 21:19:34 +0000
Message-ID: <515061.rc3562053437@nixpkgs.nixlore.dev>
In-Reply-To: <515061.rc3231675103@nixpkgs.nixlore.dev>
References: <515061@nixpkgs.nixlore.dev> <515061.rc3231675103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515061#discussion_r3562053437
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

Hey @alexma233, it seems like this is fixed up now. You should be able to rebase your branch and convert to a list now.
