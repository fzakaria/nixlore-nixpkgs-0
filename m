From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2025.10.5 -> 2025.11.0
Date: Fri, 26 Dec 2025 21:26:16 +0000
Message-ID: <463886.c3693383710@nixpkgs.nixlore.dev>
In-Reply-To: <463886@nixpkgs.nixlore.dev>
References: <463886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463886#issuecomment-3693383710
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for necroposting, but I run into the same thing during the upgrade of my esphome to 25.11. First deployment of an esp32 failed. `/var/lib/private/esphome/.platformio/penv/bin` did not indeed contain `esptool` file, so the error is not lying.

Retry helped, the file is there now.
