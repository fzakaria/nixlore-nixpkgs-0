From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Fri, 13 Nov 2026 17:15:04 +0000
Message-ID: <538136.rc4566376569@nixpkgs.nixlore.dev>
In-Reply-To: <538136.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r4566376569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiolab/default.nix b/pkgs/development/python-modules/audiolab/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    jinja2
> +    requests
> +    smart-open
> +    soundfile
> +    soxr
> +  ];
> +
> +  pythonImportsCheck = [ "audiolab" ];

We want to run tests https://github.com/pengzhendong/audiolab/tree/master/tests
