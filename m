From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner: add old versions to support old darwin systems
Date: Sat, 20 Sep 2025 05:42:56 +0000
Message-ID: <444519.c3314607801@nixpkgs.nixlore.dev>
In-Reply-To: <444519@nixpkgs.nixlore.dev>
References: <444519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444519#issuecomment-3314607801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the 25.05 release, we supported macOS 11.3, yes. The current `master` branch will release as 25.11 in a couple months, and only support macOS 14.

25.05 will still be supported until the end of the year, so we could add versions for macOS 11.3 to the stable release. But on the current unstable version, we don’t plan to support versions older than macOS 14, and after 25.05 goes out of support at the end of the year, we won’t have any supported releases for macOS 12.
