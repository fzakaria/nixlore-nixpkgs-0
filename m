From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.gsl: Propagate libgsl to octave.withPackages environment
Date: Mon, 09 Mar 2026 00:29:04 +0000
Message-ID: <496585.c4020378809@nixpkgs.nixlore.dev>
In-Reply-To: <496585@nixpkgs.nixlore.dev>
References: <496585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496585#issuecomment-4020378809
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar, before I do that, I want to try one last thing. This is another package whose release tarball ships with an already-generated `configure` and `configure.ac` script. I want to try doing the same `autoreconfHook` thing here and see if that will fix things. Because the part that looks to be failing from the nixpkgs-review in the last comment is `OCTAVE_HAS_OV_ISREAL_METHOD`, which it should as far as I know. I wonder if this is a compiler difference too.
