From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Wed, 25 Mar 2026 12:51:37 +0000
Message-ID: <501897.rc2988009527@nixpkgs.nixlore.dev>
In-Reply-To: <501897.rc2971060617@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.rc2971060617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r2988009527
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    slixmpp
> +    omemo
> +    oldmemo
> +    twomemo
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

the tests only contain dummies, but i enabled it, i guess in the future they will add some and it would be good to run them if that happens: https://github.com/Syndace/slixmpp-omemo/blob/main/tests/test_plugin.py
