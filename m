From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-esr-bin-unwrapped: 140.11.0esr -> 140.11.1esr
Date: Sat, 30 May 2026 06:56:09 +0000
Message-ID: <525433.c4582013208@nixpkgs.nixlore.dev>
In-Reply-To: <525433@nixpkgs.nixlore.dev>
References: <525433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525433#issuecomment-4582013208
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds of `firefox-esr-bin` and `firefox-latest-bin` are broken since #524793 because those packages don't provide proper `libName`. I have added a commit to fix this.
