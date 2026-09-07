From: "raingloom" <raingloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umu-launcher: crashes when ran through gamescope with capSysNice = true
Date: Mon, 07 Sep 2026 23:56:37 +0000
Message-ID: <555265.c5576955921@nixpkgs.nixlore.dev>
In-Reply-To: <555265@nixpkgs.nixlore.dev>
References: <555265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555265#issuecomment-5576955921
X-GitHub-Login: raingloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you also get a crash when you run something else, like `steam` or `vkcube`?  It kept crashing for me as well, no matter what I tried to run.  Removing the `capSysNice = true` line did fix it.
