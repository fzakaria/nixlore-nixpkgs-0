From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Fri, 25 Jul 2025 11:36:16 +0000
Message-ID: <427541.c3117465264@nixpkgs.nixlore.dev>
In-Reply-To: <427541@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#issuecomment-3117465264
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it make sense as an alternative proposal to modify `services.displayManager.sessionData.wrapper`.
> 
> I considered that for a moment, but that would have required multiple conditionals and extensive testing with all the Display Managers, so I opted for a local solution.

Reasonable.
