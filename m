From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: Move `updateScript` to `gitUpdater`
Date: Sun, 08 Mar 2026 17:38:53 +0000
Message-ID: <494880.c4019636367@nixpkgs.nixlore.dev>
In-Reply-To: <494880@nixpkgs.nixlore.dev>
References: <494880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494880#issuecomment-4019636367
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. As Buildbox doesn't use pre-release tags, I think I can get away with keeping the old `updateScript` behaviour, particularly now #487331 is merged, fixing the build error.
