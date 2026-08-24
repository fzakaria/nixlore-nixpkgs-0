From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.evdi
Date: Mon, 24 Aug 2026 08:29:33 +0000
Message-ID: <554981.c5392631700@nixpkgs.nixlore.dev>
In-Reply-To: <554981@nixpkgs.nixlore.dev>
References: <554981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554981#issuecomment-5392631700
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upgrading to [evdi 1.15.0](https://github.com/DisplayLink/evdi/releases/tag/v1.15.0) should fix this.

It still fails with v1.15.0. There is an upstream fix in https://github.com/DisplayLink/evdi/pull/592. I opened #555981 to update to 1.15.0 and include that fix.
