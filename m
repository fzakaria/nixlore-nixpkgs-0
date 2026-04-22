From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qlever: init at 0.5.46
Date: Wed, 22 Apr 2026 06:57:09 +0000
Message-ID: <512128.rc3122098541@nixpkgs.nixlore.dev>
In-Reply-To: <512128.rc3122000580@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev> <512128.rc3122000580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128#discussion_r3122098541
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-sse/default.nix b/pkgs/development/python-modules/requests-sse/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    requests
> +  ];
> +

Ok, so they ran eventually, but all failed because they need internet access. I'm gonna explicitly disable them.
