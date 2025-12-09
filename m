From: "minksd" <minksd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/tuned - Add declarative default profile
Date: Tue, 09 Dec 2025 14:04:58 +0000
Message-ID: <468985.c3632438980@nixpkgs.nixlore.dev>
In-Reply-To: <468985@nixpkgs.nixlore.dev>
References: <468985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468985#issuecomment-3632438980
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like PR [#463443](https://github.com/NixOS/nixpkgs/pull/463443) technically fixes this, however, I feel that a defaultProfile option as an abstraction may still be nice. Maybe just append a match all ${defaultProfile} = {} to the end of the new recommend section?
