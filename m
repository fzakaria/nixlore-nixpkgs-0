From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: broken and painful upgrades, gitlab has to be made available as multiple versioned packages?
Date: Fri, 11 Dec 2026 10:01:50 +0000
Message-ID: <599697.c7616810264@nixpkgs.nixlore.dev>
In-Reply-To: <599697@nixpkgs.nixlore.dev>
References: <599697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599697#issuecomment-7616810264
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully agree with Leona here. Adding versioned attributes each month and maintaining them essentially triples the amount of work maintainers need to do on up to three release branches each (unstable, release and - during the transition period - previous release).

I know this is not the desired outcome for you, but it is not something the maintainers have time for. I'm doing that with Electron already and it's not fun.
