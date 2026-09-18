From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] nodejs_24: 24.20.0 -> 24.21.0
Date: Fri, 18 Sep 2026 13:37:45 +0000
Message-ID: <561438.c5730798376@nixpkgs.nixlore.dev>
In-Reply-To: <561438@nixpkgs.nixlore.dev>
References: <561438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561438#issuecomment-5730798376
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~That's surprising, I would expect changes in `deps/histogram` to be no-op given that we use a shared `hdrhistogram_c`~

EDIT: actually that's because https://github.com/NixOS/nixpkgs/pull/517830 was not backported, so it makes sense. Based on that, I would expect `staging` to not be affected in the first place and to not need the hack-fix
