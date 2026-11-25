From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] rust_1_100: init at 1.100.0
Date: Wed, 25 Nov 2026 19:06:04 +0000
Message-ID: <593230.c7171819628@nixpkgs.nixlore.dev>
In-Reply-To: <593230@nixpkgs.nixlore.dev>
References: <593230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593230#issuecomment-7171819628
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm fine with doing this, we've backported specific versions as needed before, but do you have any particular packages which need this to get an update onto the stable branches already? i'd prefer we backport versions on-demand rather than proactively, since we don't ever remove versions from the stable branches and i'd rather not amass ≈5 of them on each stable branch for no reason. if you have a package which is using this already, good enough for me.
