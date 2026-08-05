From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Wed, 05 Aug 2026 22:19:36 +0000
Message-ID: <443520.c5198048933@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-5198048933
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much!
It worked for me!
Build failed using kernel 7.1.6
but it works with kernel 6.18.42
It is recognized on boot.
For unplugging and replugging
after insertion I needed to run:
`sudo usb_modeswitch -KQ -v a69c -p 5723`
