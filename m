From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umami: 2.19.0 -> 3.0.0
Date: Sun, 09 Nov 2025 02:15:53 +0000
Message-ID: <459931.c3507333127@nixpkgs.nixlore.dev>
In-Reply-To: <459931@nixpkgs.nixlore.dev>
References: <459931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459931#issuecomment-3507333127
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixos-release-managers Dropping MySQL support seems to be the only breaking change, and upstream reports only 2% of users used MySQL. The default in nixpkgs was to use postgres.

Should we wait for the branch-off to merge this or can it be included in 25.11?
