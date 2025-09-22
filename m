From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sss: init at 2.9.7
Date: Mon, 22 Sep 2025 14:36:36 +0000
Message-ID: <443378.rc2368748729@nixpkgs.nixlore.dev>
In-Reply-To: <443378.rc2368738901@nixpkgs.nixlore.dev>
References: <443378@nixpkgs.nixlore.dev> <443378.rc2368738901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443378#discussion_r2368748729
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sss/default.nix b/pkgs/development/python-modules/sss/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "SSSDConfig"
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  doCheck = false;

Hi,

I'll see what I can do.
In my case, I disabled it because it's mainly a wrapper for sssd.
And I couldn't find any tests.

Best Regards
