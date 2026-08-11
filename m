From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] ci/github-script: prep for typescript, convert check-target-branch
Date: Tue, 11 Aug 2026 00:54:28 +0000
Message-ID: <551319.c5247793329@nixpkgs.nixlore.dev>
In-Reply-To: <551319@nixpkgs.nixlore.dev>
References: <551319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551319#issuecomment-5247793329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically, this seems to be failing _because_ this backport hasn't been merged yet. I'm going to bypass the queue on this one. We may need to think about how to handle file renames that get imported from trusted/untrusted checkouts on `pull_request_target` runs.
