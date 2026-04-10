From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reactivex: support python 3.14
Date: Fri, 10 Apr 2026 18:50:31 +0000
Message-ID: <508007.c4226016729@nixpkgs.nixlore.dev>
In-Reply-To: <508007@nixpkgs.nixlore.dev>
References: <508007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508007#issuecomment-4226016729
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze

> @n8henrie Can you confirm that the influxdb component works fine with the changes in this PR?

Unfortunately it doesn't seem to be working -- influx not getting any updates. Not seeing any related errors in influx or in hass. Hass had some relevant changes as well (forced migration of much of influx config from yaml to GUI unfortunately) so I'm not sure if that's the issue, or something else with my setup, or this.
