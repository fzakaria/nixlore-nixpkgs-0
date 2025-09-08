From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kworker hangs on Ryzen 7 7730U
Date: Mon, 08 Sep 2025 20:50:15 +0000
Message-ID: <440740.c3267973968@nixpkgs.nixlore.dev>
In-Reply-To: <440740@nixpkgs.nixlore.dev>
References: <440740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440740#issuecomment-3267973968
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit further btw, 6.6.103 also got the broken patch without the fix, while 6.16.4 got both so it should be unaffected. I went ahead and upgraded to 6.16 on my machines, but it'd probably be a good idea to report this on lkml (I don't have the bandwidth to do that at the moment).
