From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/systemd: add many Varlink APIs since v260
Date: Mon, 22 Jun 2026 12:09:15 +0000
Message-ID: <533730.r4543850621@nixpkgs.nixlore.dev>
In-Reply-To: <533730@nixpkgs.nixlore.dev>
References: <533730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533730#pullrequestreview-4543850621
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see this test also *call* the respective units.

e.g. I don't think `systemd-mute-console@.service`  works as is. It expects `systemd-mute-console` to be in `ExecSearchPath` which I do not think is true atm?
