From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Fri, 27 Mar 2026 16:31:30 +0000
Message-ID: <499230.rc3001984015@nixpkgs.nixlore.dev>
In-Reply-To: <499230.rc3001856697@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.rc3001856697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3001984015
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdudaemon/default.nix b/pkgs/development/python-modules/pdudaemon/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pdudaemon";
> +    repo = "pdudaemon";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-TfBXuNhuxXjNI1XDtJ3DSqKxq3nbWDiZSVsY3EUEBlY=";
> +  };
> +
> +  build-system = [ setuptools-scm ];

resolved in c10e1975ff74f542e85719d0924356b82c6a51d4
