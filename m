From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Tue, 08 Sep 2026 06:52:26 +0000
Message-ID: <558714.c5580614704@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5580614704
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are your thoughts on update cadence for this being a master branch build, and just to be blunt I have to ask are we willing to keep up with a moving release like this?

@r-ryantm will automatically open update PRs on its regular cadence. We can review the resulting Nix changes and merge them. I do not think manual runtime testing is necessary for every snapshot update.

Manual intervention should only be necessary if @r-ryantm fails to open an update PR, which would mean that the package needs changes, or if someone reports a regression. In either case, we can investigate the update logs
or bug report and fix the issue.
