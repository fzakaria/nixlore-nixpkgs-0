From: "Lubsch" <Lubsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zsh-patina: 1.9.0 -> 1.10.0
Date: Wed, 02 Sep 2026 11:13:36 +0000
Message-ID: <559094.c5508648697@nixpkgs.nixlore.dev>
In-Reply-To: <559094@nixpkgs.nixlore.dev>
References: <559094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559094#issuecomment-5508648697
X-GitHub-Login: Lubsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll most likely not merge because the changes contain a bump of zsh-patina's internal client/daemon protocol (which is considered a breaking change). See https://github.com/michel-kraemer/zsh-patina/blob/1.10.0/CHANGELOG.md.
