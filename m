From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: build offline documentation
Date: Mon, 03 Nov 2025 22:09:03 +0000
Message-ID: <458103.c3482786868@nixpkgs.nixlore.dev>
In-Reply-To: <458103@nixpkgs.nixlore.dev>
References: <458103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458103#issuecomment-3482786868
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not that familiar with the python ecosystem, but putting a bunch of html files that you can't just use for a CLI tool seems silly. Part of the point of Nixpkgs is being able to just use things! Man pages just work, it is possible for an html index to just work too!

So yeah, I am suggesting that. I'm not sure what's hard to follow. Asking users to run a webserver in a terminal tab, then copy the link & port to their browser is a hassle! We deserve, and can have good tools!
