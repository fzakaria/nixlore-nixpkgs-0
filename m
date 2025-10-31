From: "simon-wg" <simon-wg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Fri, 31 Oct 2025 10:34:29 +0000
Message-ID: <452315.c3472411804@nixpkgs.nixlore.dev>
In-Reply-To: <452315@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#issuecomment-3472411804
X-GitHub-Login: simon-wg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go.
I still think webfonts are useless to even provide via package managers, but since it seems a point of contention I'll fold and leave them be. I primarily just want this version bump lol.

One thing I changed from your suggestions was to not install nerdfonts by default, since they are quite large, and the main purpose of separating the packages like this was to not have to install bloat.

Thoughts @magicquark ?
