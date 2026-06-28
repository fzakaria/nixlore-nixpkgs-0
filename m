From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sun, 28 Jun 2026 13:10:14 +0000
Message-ID: <535285.c4826196139@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4826196139
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So something is still off regarding Python 3.14 on Darwin. The tests now error out because the installer module is unavailable in pypaInstallPhase. I've been investigating this for some time now without any success, and I couldn't find any similar issues (which I'd expect since ESPHome shouldn't be that special of a Python package after all). If anyone has an idea what might cause this, let me know.
