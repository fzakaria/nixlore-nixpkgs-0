From: "gg-plato" <gg-plato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Cosmic stable 1.9.0
Date: Sun, 27 Sep 2026 13:46:06 +0000
Message-ID: <566696.c5856400680@nixpkgs.nixlore.dev>
In-Reply-To: <566696@nixpkgs.nixlore.dev>
References: <566696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566696#issuecomment-5856400680
X-GitHub-Login: gg-plato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gg-plato If you only enabled the overlay but did not add cosmic-osk to environment.systemPackages, then it's normal. The overlay only updates the packages, it doesn't update the cosmic module which enables the new packages

Thanks, that solved it, sorry to bother you.

I have another question about the change to `system76-power` done in the previous update, previously, `auto-cpufreq` couldn't run alongside `power-profiles-daemon` because both conflict and required manually disabling `power-profile-daemon` on NixOS.

Now that COSMIC transitioned to `system76-power`, enabling both `auto-cpufreq` and `system76-power` evaluates without any warning.
Does `system76-power` conflict with `auto-cpufreq` in the same way `power-profiles-daemon` did? I would assume it does.
