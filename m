From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 3.3.13 -> 3.4.6
Date: Thu, 28 Aug 2025 14:57:46 +0000
Message-ID: <436033.c3233846517@nixpkgs.nixlore.dev>
In-Reply-To: <436033@nixpkgs.nixlore.dev>
References: <436033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436033#issuecomment-3233846517
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like v3.4.6 was supposed to be a pre-release/beta, it was changed after. Downgrading the app does not work[^1], so no point in reverting. 3.4 should get a stable release in a few days anyway[^2].

[^1]: https://github.com/laurent22/joplin/issues/13036#issuecomment-3218183053
[^2]: https://joplinapp.org/help/about/release_cycle/
