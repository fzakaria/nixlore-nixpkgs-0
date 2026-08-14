From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Fri, 14 Aug 2026 08:44:51 +0000
Message-ID: <549709.c5291346959@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5291346959
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the ModuleNotFoundError, I think it would be needed to add `(toPythonModule platformio-core)` as a dependency, as esphome now directly imports the platformio python module, which is not provided by the binary we patch in:
> 
> https://github.com/esphome/esphome/blob/2026.7.4/esphome/platformio/library.py#L435 https://github.com/esphome/esphome/blob/2026.7.4/esphome/platformio/library.py#L460

@dotlambda any thoughts on this? Seems similar to the discussions we had in #535285
