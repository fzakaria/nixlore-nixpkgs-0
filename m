From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Tue, 26 May 2026 13:46:20 +0000
Message-ID: <524434.c4544634416@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434#issuecomment-4544634416
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried being clever and used IFD to dynamically populate `flashUsbSupportedBoards` from `flash_usb.py`, but it seems like that's not something I should do? Replaced it with a hardcoded list now.
