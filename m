From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Mon, 14 Sep 2026 09:19:38 +0000
Message-ID: <541907.c5661764636@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5661764636
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I was using `pkgs.intel-compute-runtime` directly, but as of 9ab6c74e84c056077dc49e561664f712ae3ce0ad / #560627, there is no `drivers` output anymore, so  `pkgs.intel-compute-runtime` is accidentally correct now 😅 

I'll give it the old rebuild and reboot and see.
