From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262 -> 262.1, restore rootprefix lookup path patch
Date: Mon, 02 Nov 2026 16:51:58 +0000
Message-ID: <577812.c6582917719@nixpkgs.nixlore.dev>
In-Reply-To: <577812@nixpkgs.nixlore.dev>
References: <577812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577812#issuecomment-6582917719
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why drop the unmerged-usr patch in this PR? Can't it be done separately from the version bump? I would merge the bump right now, but I need to think about what issues will arise from dropping the patch. At the very least, I'd rather see the relative symlink logic added to the rust program in `makeInitrdNG` rather than the surrounding bash, and I think the `envfs` module needs a slight alteration.
