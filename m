From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gexiv2:_0.14.6_=E2=86=92_0.16.0?=
Date: Thu, 19 Mar 2026 10:02:52 +0000
Message-ID: <501263.c4089029425@nixpkgs.nixlore.dev>
In-Reply-To: <501263@nixpkgs.nixlore.dev>
References: <501263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501263#issuecomment-4089029425
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a API breaking change and breaks all downstream reverse dependencies. For example you may find it now shipping a different pkgconfig file (`gexiv2-0.16.pc` instead of `gexiv2.pc`). I think this should be done as a new package.

(We usually do major GNOME bumps in a mono PR on the wip-gnome branch, I think we will start this after `@jtojnar` finishes their travelling)
