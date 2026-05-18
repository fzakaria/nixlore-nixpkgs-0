From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: morgen: GPU access not allowed
Date: Mon, 18 May 2026 12:24:49 +0000
Message-ID: <507495.c4477627761@nixpkgs.nixlore.dev>
In-Reply-To: <507495@nixpkgs.nixlore.dev>
References: <507495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507495#issuecomment-4477627761
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a bit of a mess because Morgen relies on Chromium 37, which has been removed from nixpkgs.

I moved to the webapp at `web.morgen.so` with a start script `chromium --app=https://web.morgen.so`
