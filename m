From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmtrans: 1.2 -> 1.3, fix future build failure due to minizip-ng
Date: Tue, 12 May 2026 13:19:47 +0000
Message-ID: <518677.c4430891377@nixpkgs.nixlore.dev>
In-Reply-To: <518677@nixpkgs.nixlore.dev>
References: <518677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518677#issuecomment-4430891377
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note for future maintainers:
The next release of vgmtrans will extend the "USE_SYSTEM_*" interface to allow us to dynamically link against pre-compiled shared objects more easily.

This will remove the need to link in sources in the pre-configure step.
