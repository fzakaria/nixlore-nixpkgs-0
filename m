From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: Add Fish shell completions, generate others from source when possible
Date: Tue, 10 Feb 2026 21:16:07 +0000
Message-ID: <469996.c3880758069@nixpkgs.nixlore.dev>
In-Reply-To: <469996@nixpkgs.nixlore.dev>
References: <469996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469996#issuecomment-3880758069
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. Built this on top the merge base of staging as of today. Specifically I built `ripgrep` and `cargo`. Had the wrong flag for `installShellCompletions`, `--name` -> `--cmd`. Once I fixed that it worked fine.
