From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: unify and fix packages using R CMD config --ldflags
Date: Thu, 16 Jul 2026 00:48:05 +0000
Message-ID: <542307.c4986817334@nixpkgs.nixlore.dev>
In-Reply-To: <542307@nixpkgs.nixlore.dev>
References: <542307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542307#issuecomment-4986817334
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we want it to propagate in this case? R is instructing to link against it after all.
