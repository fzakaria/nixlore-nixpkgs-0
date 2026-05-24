From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kulala-core: init at 0.6.0; vimPlugins.kulala-nvim: 5.3.4 -> 6.1.0
Date: Sun, 24 May 2026 22:57:39 +0000
Message-ID: <523733.c4530430638@nixpkgs.nixlore.dev>
In-Reply-To: <523733@nixpkgs.nixlore.dev>
References: <523733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523733#issuecomment-4530430638
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test it? I still have the same error

Nope, was hoping you were going to verify before merge. I can reproduce locally, we might want to rollback the vimPlugin update if kulala doesn't work right on v6 atm. Looks like they are pushing rapid releases with v6 for so it's probably broken/unstable upstream.
