From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: fix static build and tests
Date: Tue, 30 Jun 2026 18:19:27 +0000
Message-ID: <530314.r4603005057@nixpkgs.nixlore.dev>
In-Reply-To: <530314@nixpkgs.nixlore.dev>
References: <530314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530314#pullrequestreview-4603005057
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good, but I'm afraid it may be for naught, as `cryfs` could be removed before 26.11 releases due to its dependence on `fuse2`.
