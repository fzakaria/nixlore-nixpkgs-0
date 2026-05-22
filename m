From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Fri, 22 May 2026 23:14:42 +0000
Message-ID: <497402.c4523291095@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4523291095
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we can always revert if this causes any real issues, (or have a `fetchtorrent2`? :D) it's better to move forward and fix bugs. Thanks for your effort on this. I approve it, but I'll wait for someone more senior to come along and merge it, since it touches the dotfiles in the repo root and I don't want to accidentally break some expectation. I'll share this around.
