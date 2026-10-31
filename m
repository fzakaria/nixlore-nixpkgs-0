From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Sat, 31 Oct 2026 05:12:13 +0000
Message-ID: <578526.rc4430640048@nixpkgs.nixlore.dev>
In-Reply-To: <578526.patch.027d71b00894@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev> <578526.patch.027d71b00894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#discussion_r4430640048
X-GitHub-Login: huantianad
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

do you mind rebasing/stacking on the aw-core version bump so we can test it works with the new version?
