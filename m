From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cue: ldflags version injection is now a no-op
Date: Wed, 04 Mar 2026 12:12:07 +0000
Message-ID: <496528.c3997166057@nixpkgs.nixlore.dev>
In-Reply-To: <496528@nixpkgs.nixlore.dev>
References: <496528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496528#issuecomment-3997166057
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We strip the `.git` folder and all other VCS information from our downloaded sources as they contain reproducibility and hash stability issues, so not sure if it would display any version info.

cc package maintainer @aaronjheng
