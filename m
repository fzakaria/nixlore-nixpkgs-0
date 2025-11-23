From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper, libswell: fix directory opening
Date: Sun, 23 Nov 2025 23:02:07 +0000
Message-ID: <464248.r3498063605@nixpkgs.nixlore.dev>
In-Reply-To: <464248@nixpkgs.nixlore.dev>
References: <464248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464248#pullrequestreview-3498063605
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mainly some modernization/convention stuff, and a couple of small fixes to the phases. Looks like we're also missing `PRELOAD_GDK=1` in the make flags, which cfillion mentions in the original thread where we got the patch https://forum.cockos.com/showthread.php?p=2808822
