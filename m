From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Sun, 31 May 2026 21:56:14 +0000
Message-ID: <524434.c4588215099@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434#issuecomment-4588215099
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would help to avoid confusion if one uses a compatible board with an incompatible destination.
> 
> That's not something that can happen atm. Unless you have `serial` set for a board but are actually trying to flash it via CAN, which I'd say is pretty obvious user error. If you'd set both `serial` **and** `canbus_uuid` you (are supposed to) trigger an assertion.

well, I do mean it for the cases user wants to push it via can, while not specifying it

imo that can easily happen if one mixes up configs, or copy-pastes mcu... but i can do it later)
