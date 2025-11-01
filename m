From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: replace `systemd` with `systemdLibs`
Date: Sat, 01 Nov 2025 10:06:58 +0000
Message-ID: <457157.r3407256329@nixpkgs.nixlore.dev>
In-Reply-To: <457157@nixpkgs.nixlore.dev>
References: <457157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457157#pullrequestreview-3407256329
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested `tmux` with this pull request after cherry-picking the commit onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15).  Common functions still work flawlessly (creating/switching panes/windows).  Also, tmux still places panes into separate control groups ("tmux-spawn-..."), hence systemd integration apparently works as expected.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
