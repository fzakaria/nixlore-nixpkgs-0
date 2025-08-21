From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages.chickenEggs: Adapt update script to infrastructure changes
Date: Thu, 21 Aug 2025 08:23:30 +0000
Message-ID: <433457.c3209522761@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457#issuecomment-3209522761
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doesn't allow us to (conveniently) access old egg versions 

I think with the `eggs-5-all` repo that should also be possible. But lets try to use as many latest versions as possible. If one egg needs an older version, maybe we can use a manual override for that.
