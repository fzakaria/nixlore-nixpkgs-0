From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: allow canbus_uuid instead of serial
Date: Wed, 10 Sep 2025 13:34:00 +0000
Message-ID: <439218.c3275010528@nixpkgs.nixlore.dev>
In-Reply-To: <439218@nixpkgs.nixlore.dev>
References: <439218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439218#issuecomment-3275010528
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it looks like the flash binary was always generated until: https://github.com/NixOS/nixpkgs/pull/243475, but then the assertion wasn't updated to account for the new option.
