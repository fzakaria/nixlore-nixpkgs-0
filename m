From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 19:40:44 +0000
Message-ID: <427541.c3114703401@nixpkgs.nixlore.dev>
In-Reply-To: <427541@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#issuecomment-3114703401
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense as an alternative proposal to modify `services.displayManager.sessionData.wrapper`.

I considered that for a moment, but that would have required multiple conditionals and extensive testing with all the Display Managers, so I opted for a local solution.
