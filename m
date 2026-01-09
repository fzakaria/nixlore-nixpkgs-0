From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Fri, 09 Jan 2026 10:39:58 +0000
Message-ID: <478174.c3728360571@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-3728360571
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add a `network-online.target` dependency to ensure-printers, but really it should work regardless of the whether the printer is available. 

This seems to be only relevant for IPP printers, for which you can use the [method](https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2200268221) I discovered. I think this should be documented.
