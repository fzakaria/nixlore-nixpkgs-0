From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 22:15:45 +0000
Message-ID: <446056.c3336103275@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3336103275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the only that made it work for me: https://github.com/Mic92/nixpkgs/commit/3d4eec1f255db98bbca05a8b4b02924631d4da77

It seems that `-j` wasn't enough. I tested this on a 384 threads (2 socket) AMD EPYC and 192 threads ampere machine.
