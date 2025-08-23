From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crush: 0.6.1 -> 0.7.4
Date: Sat, 23 Aug 2025 12:39:56 +0000
Message-ID: <435690.c3216914729@nixpkgs.nixlore.dev>
In-Reply-To: <435690@nixpkgs.nixlore.dev>
References: <435690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435690#issuecomment-3216914729
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workflow: Inspected both parents of the merge and returned to the one that was staging-next, and not master. Then redid the merge without mergiraf.

If the merge was re-done correctly, shouldn't then `crush` have stayed at `0.6.1`? I don't even see the correct version in [staging-next](https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/by-name/cr/crush/package.nix), so it looks like it just got lost.

Is somebody checking all the other affected packages?
