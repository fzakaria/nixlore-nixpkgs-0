From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Mon, 18 Aug 2025 05:54:18 +0000
Message-ID: <426765.c3195222882@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3195222882
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you make a good point there, maybe offering that toggle wouldn't be the best plan, and besides as mentioned elsewhere any insecure packages wouldn't be available in the installer anyways, so with the example of broadcom_sta you'd have to use an alternative internet connection regardless, and then once installed you can figure out if you want to accept the risks of the insecure packages.

I *definitely* would agree that there should be some sort of testing for this. As I remarked to a friend, how was *I* allowed to get as far as ***breaking the installer for everyone*** (...who was running specific hardware) without any warnings or blockers in one simple pull request?
