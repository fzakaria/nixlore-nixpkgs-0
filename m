From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: unify and fix packages using R CMD config --ldflags
Date: Thu, 16 Jul 2026 10:25:12 +0000
Message-ID: <542307.c4990779283@nixpkgs.nixlore.dev>
In-Reply-To: <542307@nixpkgs.nixlore.dev>
References: <542307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542307#issuecomment-4990779283
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't know if directly propagating e.g. `icu` is a very good idea, since as you might have seen, some packages are prone to breaking when using the wrong `icu`
