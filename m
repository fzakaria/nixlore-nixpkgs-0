From: "ThePhoenix44" <ThePhoenix44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.2.4133.94 -> 8.2.4133.96
Date: Sun, 01 Nov 2026 17:11:58 +0000
Message-ID: <581068.c6561184839@nixpkgs.nixlore.dev>
In-Reply-To: <581068@nixpkgs.nixlore.dev>
References: <581068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581068#issuecomment-6561184839
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ThePhoenix44 : maybe this is worth reporting to jujutsu ?

Seems to be a known issue unfortunately, so was very much on me - I found this on their website under git comparability when trying to figure out what went wrong. 😑 

"Shallow clones: Kind of. Shallow commits all have the virtual root commit as their parent. However, deepening or fully unshallowing a repository is currently not yet supported and will cause issues"

https://docs.jj-vcs.dev/latest/git-compatibility/
