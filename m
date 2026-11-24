From: "ekisu" <ekisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vita3k: 4065 -> 4403, build from source, enable on aarch64-{linux,darwin}
Date: Tue, 24 Nov 2026 04:00:57 +0000
Message-ID: <592277.r6033456389@nixpkgs.nixlore.dev>
In-Reply-To: <592277@nixpkgs.nixlore.dev>
References: <592277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592277#pullrequestreview-6033456389
X-GitHub-Login: ekisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine on my machine (Linux, KDE Plasma); runs a game to main menu. Not sure how I feel with the CMake patches 🤔, but they seem small enough.

I'm kinda confused by what you meant by:

> What started as a simple version bump turned into a much bigger change

Could you highlight some of the issues you've faced when trying to advance the AppImage approach? I've done a small fix to the AppImage build in https://github.com/NixOS/nixpkgs/pull/592413 and it seems simple/small enough, not sure if I'm missing anything.

Reviewed-by: ekisu <ekisu@users.noreply.github.com>
