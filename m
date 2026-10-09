From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Fri, 09 Oct 2026 15:30:13 +0000
Message-ID: <567337.c6084004170@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#issuecomment-6084004170
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/pull/567337#discussion_r4115645487, I'm still open to landing this,[^1] I've just been holding off in the hope that someone with a stronger opinion for or against will weigh in.

[^1]: I think this could be useful in a fairly narrow scenario: someone has cloned a project and wants to build its checks, but has no intention of installing or running its "treefmt" wrapper. If they haven't made any local changes, they may be able to substitute the already-cached check result without needing to fetch the wrapper and its potentially large closure.
