From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynauty: init at 2.8.8.1
Date: Tue, 11 Aug 2026 08:21:03 +0000
Message-ID: <538068.rc3756321981@nixpkgs.nixlore.dev>
In-Reply-To: <538068.rc3611511289@nixpkgs.nixlore.dev>
References: <538068@nixpkgs.nixlore.dev> <538068.rc3611511289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538068#discussion_r3756321981
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynauty/default.nix b/pkgs/development/python-modules/pynauty/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  setuptools,
> +  wheel,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pynauty";
> +  version = "2.8.8.1";
> +  pyproject = true;

No, I thought I had changed it, but somehow I didn’t. Thanks for catching it. I’ve fixed it now.
