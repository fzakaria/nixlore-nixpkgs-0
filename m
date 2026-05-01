From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 24.10.115 -> 26.02.116
Date: Fri, 01 May 2026 07:14:57 +0000
Message-ID: <512574.r4210386350@nixpkgs.nixlore.dev>
In-Reply-To: <512574@nixpkgs.nixlore.dev>
References: <512574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512574#pullrequestreview-4210386350
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds on `x86_64-linux`
- Verified that a few basic `ros` commands work
  - I noticed that it sometimes tries to find `ros` in `PATH` (e.g. `ros init something` works fine but outputs `sh: line 1: ros: command not found`), but that's not a regression and happened before this update as well.
- Verified that the updated `meta.changelog` is accessible ([link](https://github.com/roswell/roswell/blob/v26.02.116/ChangeLog))

Reviewed-by: thunze <thunze@users.noreply.github.com>
