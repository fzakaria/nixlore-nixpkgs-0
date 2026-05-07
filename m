From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Thu, 07 May 2026 12:42:19 +0000
Message-ID: <517588.c4397186573@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#issuecomment-4397186573
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't say I love how old some of those python packages are. I guess it's possible that `plover-dict-commands`, which was last _committed to_ nearly a decade ago, works perfectly with modern python, modern plover, and modern dependencies, but let's be honest, that's pretty unlikely. I'd at least flag this (and `plover-modal-dictionary`, last committed to 4 years ago) with `plover-lapwing-aio`'s upstream. Even if everything works now, at some point something's bound to break and I'd rather us not have to maintain a fork of them.
