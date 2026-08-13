From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: add RestartSec
Date: Thu, 13 Aug 2026 12:16:40 +0000
Message-ID: <534020.c5280278457@nixpkgs.nixlore.dev>
In-Reply-To: <534020@nixpkgs.nixlore.dev>
References: <534020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534020#issuecomment-5280278457
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sense. My main point though is that `StartLimitIntervalSec = 0;` makes a lot of sense as NixOS service default because for an ioT devices server like `zigbee2mqtt` one doesn't really want it to terminate at all unless explicitly stopped, no matter if it's due to a cable pull or something else.
