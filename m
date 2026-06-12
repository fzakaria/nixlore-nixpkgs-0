From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cockpit-zfs
Date: Fri, 12 Jun 2026 07:52:07 +0000
Message-ID: <530137.c4688866469@nixpkgs.nixlore.dev>
In-Reply-To: <530137@nixpkgs.nixlore.dev>
References: <530137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530137#issuecomment-4688866469
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected, and commit 00e16e88fac47cb8da7d0ba82fdc6f3e169c3354 is the first failing.
This is a staging commit that contains a Node.js update from 25 to 26 and an update from Node.js 24.14.1 to 24.15.0
This is probably linked to https://github.com/yarnpkg/berry/issues/7106.
