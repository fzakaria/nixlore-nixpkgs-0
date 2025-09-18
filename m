From: "ritiek" <ritiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Thu, 18 Sep 2025 08:47:45 +0000
Message-ID: <443520.c3306321728@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3306321728
X-GitHub-Login: ritiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm new to kernel dev but I'd like to help with the testing effort if possible.

I've a Radxa Zero 3W which has the aic8800 chip. I'm currently running NixOS on the board and using an external Realtek WiFi adapter for now which looks to have worked out of the box. Am I to start by adding in `aic8800-firmware` to my `hardware.firmware`, rebuild reboot and go from there?
