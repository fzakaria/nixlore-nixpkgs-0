From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sat, 08 Aug 2026 10:23:56 +0000
Message-ID: <550245.c5225691154@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#issuecomment-5225691154
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know much about the device builder but i noticed it currently starts its remote-build listener on `0.0.0.0:6055` by default, additional to the web interface. In case this needs to be reachable from the outside this port should be added to `openFirewall` and possibly needs options so we can modify the listen address and port.
