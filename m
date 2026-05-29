From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Fri, 29 May 2026 12:19:58 +0000
Message-ID: <524434.c4574891430@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434#issuecomment-4574891430
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CAN device UUID can be retrieved [like this](https://www.klipper3d.org/CANBUS.html#finding-the-canbus_uuid-for-new-micro-controllers) btw, maybe a wrapped version of the `canbus_query.py` script could be added to `$out/bin` for easier usage?

I think I just ran this manually once during development.
