From: "bbalp" <bbalp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Fri, 21 Aug 2026 08:55:45 +0000
Message-ID: <552987.c5367758998@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#issuecomment-5367758998
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flatpak reports 1.16.7 with these changes, 1.16.20260810 makes no sense to me, it breaks the semver convention. But I agree that since there isn't a release, the Nix package could hold a different version than the one the flatpak binary reports. I leave this decision to the maintainers.

Edit: 1.16.7-20260810 would be a valid pre-release version
