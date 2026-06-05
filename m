From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: several improvements
Date: Fri, 05 Jun 2026 01:40:59 +0000
Message-ID: <528168.c4627397869@nixpkgs.nixlore.dev>
In-Reply-To: <528168@nixpkgs.nixlore.dev>
References: <528168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528168#issuecomment-4627397869
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked with `ldd` to ensure the qt modules and everything got added with the new convention when needed I opened Krita, Shotcut, Kdenlive and tested timeline and things specific to the code and see no regressions. I reviewed the docs and some issues on qt naming and callPackage causing a ruckus but not something I really block for after reviewing the code with the current docs it matches what is the standard set forth. I believe the Operator additions and new cmake strategy compliment the code well please squash those commits down before merge
