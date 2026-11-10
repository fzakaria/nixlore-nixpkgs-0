From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Tue, 10 Nov 2026 21:30:41 +0000
Message-ID: <578526.rc4530778356@nixpkgs.nixlore.dev>
In-Reply-To: <578526.rc4430640048@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev> <578526.rc4430640048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#discussion_r4530778356
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -17,16 +18,29 @@
> [...]
> +          self.pythonRelaxDepsHook
> +        ];
> +        pythonRelaxDeps = (oldAttrs.pythonRelaxDeps or [ ]) ++ [ "peewee" ];
> +        doCheck = false;
> +      });
> +    }
> +  );
> +

done, rebased on master now that #573451 landed, the peewee override is gone
