From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epsonscan2: can't scan over WiFi
Date: Mon, 23 Nov 2026 18:28:46 +0000
Message-ID: <537459.c7110220766@nixpkgs.nixlore.dev>
In-Reply-To: <537459@nixpkgs.nixlore.dev>
References: <537459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537459#issuecomment-7110220766
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran in to this (same GUI error) with a network scanner (ET-8550) & `withNonFreePlugins = true;` on NixOS 26.05
ICMP ping worked between attempts.
So switched to simple-scan (already set up) to do what I needed.
Went back to collect logs from epsonscan2, but it's working fine now (connect & scan), including after a reboot (no generation changes between boots)
No buttons on the scanner touched and I didn't connect to the admin interface in between.
edit: scanner not rebooted and epsonscan2 worked previously

So guess in my case

- The scanner got in to a state simple-scan can correct that epsonscan2 can't.
- simple-scan changed something on my computer epsonscan2 needed, that persists between boots
