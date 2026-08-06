From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 06 Aug 2026 00:56:45 +0000
Message-ID: <549709.c5199166710@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5199166710
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod It seems to me like our python package versions are leaking into esphome builds, which causes version constraint mismatches. Not sure if that is my esphome config or not. Please test and confirm whether the update works for you.
