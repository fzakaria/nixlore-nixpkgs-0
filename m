From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.extra-cmake-modules: fix SYSTEMDUSERUNITDIR
Date: Fri, 01 Aug 2025 11:08:29 +0000
Message-ID: <430078.c3144194575@nixpkgs.nixlore.dev>
In-Reply-To: <430078@nixpkgs.nixlore.dev>
References: <430078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430078#issuecomment-3144194575
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That doesn't look normal, the unit is picked up normally for me, and systemd in fact [prefers `share` paths](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html).

I am guessing here, but only with the package in `environment.systemPackages` and `"/share"` in `environment.pathsToLink`, right? Instead, adding it to `systemd.packages` should preferably suffice, which is not the case for me ATM.
