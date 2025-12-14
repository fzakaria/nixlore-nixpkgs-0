From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages fails to build when platformVersions set to latest
Date: Sun, 14 Dec 2025 00:36:09 +0000
Message-ID: <468525.c3649984712@nixpkgs.nixlore.dev>
In-Reply-To: <468525@nixpkgs.nixlore.dev>
References: <468525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468525#issuecomment-3649984712
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#470569 should fix it. We now pick the latest minor version of each platform when keying by the [API level](https://apilevels.com/).
