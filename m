From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: disable autologs by default
Date: Mon, 01 Dec 2025 18:25:14 +0000
Message-ID: <466799.c3598187681@nixpkgs.nixlore.dev>
In-Reply-To: <466799@nixpkgs.nixlore.dev>
References: <466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466799#issuecomment-3598187681
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought this was only necessary on build-time, but I'm mistaken. I also see what @Aleksanaa meant with this being a runtime path, now.

> It is possible to pass the `-nl` flag to disable the log, in which case it runs fine.
> 
> Given that `chipsec` is very much a research tool (there is a big warning when loading the kernel driver to not use it in production systems), I don't know how concerned I am about the potential information leak.

Which do you think is better? disabling the logs or keeping things as they are? I'd also like to know what @risicle thinks as well.
