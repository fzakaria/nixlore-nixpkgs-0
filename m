From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: update electron 36 -> 37
Date: Sun, 09 Nov 2025 14:14:32 +0000
Message-ID: <460058.c3508396498@nixpkgs.nixlore.dev>
In-Reply-To: <460058@nixpkgs.nixlore.dev>
References: <460058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460058#issuecomment-3508396498
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like release-25.05 and master diverged in the commit f2263fb5bc57cc6495253c9207d0c67e8921e1a5 ("joplin-desktop: build from source"), where on master it used `yarn-berry_4` but in the cherry-pick it was changed to `yarn-berry_3`. That's the conflicting line now.

But it doesn't need to be fixed just yet, because electron_36 isn't marked as EOL in release-25.05 :-)
