From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 03 Sep 2026 18:02:03 +0000
Message-ID: <510072.rc3927278359@nixpkgs.nixlore.dev>
In-Reply-To: <510072.rc3198186629@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.rc3198186629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r3927278359
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  # Do not run pyTest, causes infinite recursion as `buildstream-plugins`
> +  # depends on `Buildstream`, and vice-versa for tests.
> +  # May be fixable by skipping certain tests? TODO.

Decided to resolve this thread for now and work on this in a follow-up PR.

I don't want to block this PR any further with the `passthru` tests, so let's work on it another time.
