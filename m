From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] opensmtpd: 7.6.0p1 -> 7.8.0p0
Date: Sun, 09 Nov 2025 14:05:32 +0000
Message-ID: <457614.c3508388158@nixpkgs.nixlore.dev>
In-Reply-To: <457614@nixpkgs.nixlore.dev>
References: <457614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457614#issuecomment-3508388158
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep good catch, looking at the OpenSUSE post I think we are good and this is backportable. They also backported the changes on their side and I do not think the change could affect real usage. Backporting the whole upgrades seem OK.
