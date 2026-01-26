From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 09:00:49 +0000
Message-ID: <483150.c3798520680@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3798520680
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Circular reasoning are giving me headaches :) could you clarify a bit more please?

You're saying that this PR should be the first to be merged, but it might fail because of missing `magic-vlsi` fix from #483019.

Then, in #483019, you're writing: `Nix review might fail because of the missing or-tools fix.`

IMO, if those patches are meant to be merged **TOGETHER**, **AT THE SAME TIME**, then only 1 PR must be opened, not 2.
