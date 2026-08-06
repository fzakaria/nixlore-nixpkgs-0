From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: disbaled MOZ_TELEMETRY_REPORTING
Date: Thu, 06 Aug 2026 00:44:40 +0000
Message-ID: <549610.c5199092526@nixpkgs.nixlore.dev>
In-Reply-To: <549610@nixpkgs.nixlore.dev>
References: <549610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549610#issuecomment-5199092526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You enabled telemetry in the first place by enabling [MOZILLA_OFFICIAL](https://firefox-source-docs.mozilla.org/toolkit/components/telemetry/internals/preferences.html#:~:text=MOZILLA%5FOFFICIAL), not sure why you are doing that.
