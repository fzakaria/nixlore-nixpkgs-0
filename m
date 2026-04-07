From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutterPackages: refactor
Date: Tue, 07 Apr 2026 04:47:41 +0000
Message-ID: <500309.c4196517482@nixpkgs.nixlore.dev>
In-Reply-To: <500309@nixpkgs.nixlore.dev>
References: <500309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500309#issuecomment-4196517482
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I don't love that this entire PR was a single 4k+ line commit, or that it was merged so quickly.

Particularly I have comments on the artifact handling; we used to do it this way, but moved away from it for specific reasons.

I'd like to revert this. It should be resubmitted in a format that is more appropriate for review (i.e. multiple commits or even PRs).
