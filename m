From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.gsl: Propagate libgsl to octave.withPackages environment
Date: Mon, 09 Mar 2026 15:16:41 +0000
Message-ID: <496585.c4024505028@nixpkgs.nixlore.dev>
In-Reply-To: <496585@nixpkgs.nixlore.dev>
References: <496585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496585#issuecomment-4024505028
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a shame. Oh well. I'll remove the 2nd commit, and pull your diff in, marking `gsl` as broken for darwin, and calling it there. I don't want to dig and figure out why the old upstream is broken.
