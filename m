From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Thu, 21 Aug 2025 21:56:43 +0000
Message-ID: <433242.c3212193583@nixpkgs.nixlore.dev>
In-Reply-To: <433242@nixpkgs.nixlore.dev>
References: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242#issuecomment-3212193583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New changes

- Added <https://github.com/duckstation/chtdb> as a new subpackage which allows for using cheats and patches within the UI and gets closer to packaging parity with upstream releases.
- Set PNG icon to 512x512 icon directory instead of erroneously setting it as scalable.
- Minor inconsistencies removed.

Please test to make sure that cheats/patches do work. I was able to give myself unlimited lives in Crash Bandicoot 1 and the UI reported cheats being loaded in.
