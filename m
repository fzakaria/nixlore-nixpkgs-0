From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system76-scheduler: sandbox the daemon
Date: Tue, 24 Nov 2026 08:40:21 +0000
Message-ID: <592250.c7126419775@nixpkgs.nixlore.dev>
In-Reply-To: <592250@nixpkgs.nixlore.dev>
References: <592250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592250#issuecomment-7126419775
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, thanks for working on this!
- commit message reads like a terse llm prompt and not like a commit message
- you didn't say whether/how you tested the result apart from systemd-analyze (which is great but cannot check whether the service's actual functionality is intact)
- is there any upstream discussion about hardening this service (it's ok if there isn't -- I have no idea how seriously do the S76 folks take their distro's desktop security in the first place, just curious)?
