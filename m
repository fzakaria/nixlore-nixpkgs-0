From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Sun, 07 Dec 2025 21:06:08 +0000
Message-ID: <468755.c3623366670@nixpkgs.nixlore.dev>
In-Reply-To: <468755@nixpkgs.nixlore.dev>
References: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755#issuecomment-3623366670
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little funny. I never guessed software in Nixpkgs would break because we ship libraries *too* up to date. Ha.

That said I'm not sure how to approach this. I can downgrade the library version locally with an override but I also have no clue what the official policy is. Not to mention the maintenance burden of actually having to remember about the override. 

Since I'm out of commission for the time being, I'll wait for someone with more experience to chime in. Sorry if I'm not able to respond to this issue in a timely manner.
