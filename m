From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: doesn't install `gmake` symlink
Date: Sat, 29 Nov 2025 22:12:28 +0000
Message-ID: <466390.c3591982496@nixpkgs.nixlore.dev>
In-Reply-To: <466390@nixpkgs.nixlore.dev>
References: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390#issuecomment-3591982496
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a pure devshell there's ways to do that. You also wouldn't add `make` to a shell as it's already part of stdenv.
