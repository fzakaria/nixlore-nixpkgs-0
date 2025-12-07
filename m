From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: update POSIX_C_SOURCE declaration to fix build on FreeBSD
Date: Sun, 07 Dec 2025 03:31:37 +0000
Message-ID: <468564.c3621551632@nixpkgs.nixlore.dev>
In-Reply-To: <468564@nixpkgs.nixlore.dev>
References: <468564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468564#issuecomment-3621551632
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered that, but on a platform which doesn't have CI I would really like to apply patches unconditionally so they get looked at when the package upgrades and the patch no longer applies. This going to staging is a minor inconvenience in that light.
