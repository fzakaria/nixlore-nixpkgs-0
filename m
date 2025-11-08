From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercell-wx: 0.4.9 -> 0.5.3
Date: Sat, 08 Nov 2025 01:46:29 +0000
Message-ID: <454201.c3505578487@nixpkgs.nixlore.dev>
In-Reply-To: <454201@nixpkgs.nixlore.dev>
References: <454201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454201#issuecomment-3505578487
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet this is the conan support for `mesa-glu` and Cmake that upstream is relying on. Conan packaging can wrap the package up to support Cmake `find_package` in consuming projects, but sometimes the Cmake module names don't match the Cmake modules distributed with the package itself.

In this case, Nixpkgs `mesa_glu.dev` only appears to provide support for `pkg-config`.
