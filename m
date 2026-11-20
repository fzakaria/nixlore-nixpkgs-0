From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot_2_3: mark insecure
Date: Fri, 20 Nov 2026 19:47:24 +0000
Message-ID: <590955.c7049062425@nixpkgs.nixlore.dev>
In-Reply-To: <590955@nixpkgs.nixlore.dev>
References: <590955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590955#issuecomment-7049062425
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That might be worth removing for NixOS release 26.11

Personally I think we should never remove stateVersion checks because of how big of a deal we make about them. Instead should just let people get warn via this insecure mark for a release cycle, then change it to a throw in 27.05, forcing them to manually override.
