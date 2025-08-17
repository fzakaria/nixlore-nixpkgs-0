From: "dubhater" <dubhater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtw88: makes the whole system unstable
Date: Sun, 17 Aug 2025 20:12:11 +0000
Message-ID: <434356.c3194624799@nixpkgs.nixlore.dev>
In-Reply-To: <434356@nixpkgs.nixlore.dev>
References: <434356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434356#issuecomment-3194624799
X-GitHub-Login: dubhater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it better if you disable the LED blinking? ``echo none > /sys/class/leds/rtw88*/trigger``
