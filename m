From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: 21.1.24 -> 21.1.25
Date: Tue, 27 Oct 2026 14:47:50 +0000
Message-ID: <575526.r5669073618@nixpkgs.nixlore.dev>
In-Reply-To: <575526@nixpkgs.nixlore.dev>
References: <575526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575526#pullrequestreview-5669073618
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diagnosed and looks like xorg cherry picked from main which broke driver ABI causing AMD machines to crash, revert is here.

https://gitlab.freedesktop.org/xorg/xserver/-/commit/a10192e7c3237a707e9bb712a566e2f14415dddd

Main Upstream issue:
https://gitlab.freedesktop.org/xorg/xserver/-/work_items/1930

If you would add the revert commit as a patch please or I will open a PR and do it there figured since you had one open you might be able
