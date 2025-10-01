From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest_libre: mark as broken
Date: Wed, 01 Oct 2025 09:25:14 +0000
Message-ID: <447562.c3355477192@nixpkgs.nixlore.dev>
In-Reply-To: <447562@nixpkgs.nixlore.dev>
References: <447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447562#issuecomment-3355477192
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a while since I looked closely at the "deblobbing" scripts, but they rely on fairly crude heuristics, and unless the individual drivers are explicitly special cased, I'd expect it to remove any and all attempts to load firmware onto anything. Also, having third party free firmware is sadly rather uncommon and it's very unlikely you actually have hardware that has it.
