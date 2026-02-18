From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] boost 1.89 update build failures
Date: Wed, 18 Feb 2026 08:54:50 +0000
Message-ID: <485826.c3919510588@nixpkgs.nixlore.dev>
In-Reply-To: <485826@nixpkgs.nixlore.dev>
References: <485826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485826#issuecomment-3919510588
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `asio*`: as the library apparently [got included](https://think-async.com/Asio/LatestStableRelease.html) in boost 1.89, I'm not sure what's the best way forward here. (I don't know this ecosystem.)

Looking at the link, it doesn't seem like they will stop maintaining the distribution of it from [their site](https://think-async.com/Asio/Download.html), so I don't think we should stop maintaining our `asio` or put an `asio` alias.
