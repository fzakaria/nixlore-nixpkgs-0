From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Sat, 31 Jan 2026 08:52:39 +0000
Message-ID: <483785.c3827940425@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3827940425
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using static ipv4 addresses on my lan. It's offline as in no ping to the server, nor to anything else.

Yeah, but try running that command, it will test whether the bridge works at the link layer.

> Then a few seconds after I have opened my user session it goes down.

Do you see anything in the logs?
