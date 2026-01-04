From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ibus march, mtune
Date: Sun, 04 Jan 2026 06:11:30 +0000
Message-ID: <474411.c3707774859@nixpkgs.nixlore.dev>
In-Reply-To: <474411@nixpkgs.nixlore.dev>
References: <474411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474411#issuecomment-3707774859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> march and mtune gcc compiler flags for entire system

This will probably unveil many broken packages, as I have tried that myself in the past. The issues are usually a bit more complex and sometimes boil down to upstream issues or race conditions in the build system. Generally for those kinds of issues you need to dig down the issue yourself as those kinds of overlays count as custom settings where you are on your own.

---

Also please respect the label choices by well known and trusted users.
