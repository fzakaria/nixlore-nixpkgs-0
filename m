From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Sat, 11 Apr 2026 18:34:29 +0000
Message-ID: <503933.r4094062963@nixpkgs.nixlore.dev>
In-Reply-To: <503933@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#pullrequestreview-4094062963
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/music-assistant/server/releases/tag/2.8.3 has since been released. Please update and squash your `music-assistant: 2.x.x -> 2.8.x` commits into just one. 

Especially since they don't help with cherry-picking. E.g. when you implemented https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3034006211 you regressed it in `2.8.0` and `2.8.1`.

I believe after this we are finally good to go.
