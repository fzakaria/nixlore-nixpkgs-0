From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Wed, 05 Aug 2026 14:05:13 +0000
Message-ID: <536489.c5192789746@nixpkgs.nixlore.dev>
In-Reply-To: <536489@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#issuecomment-5192789746
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the macos sandbox does not like the cli-only `openscad -o ...` tests, because it doesn't have access to the WindowServer and thus segfaults. I disabled those tests for `aarch64-darwin`

It should theoretically still be executable by the user, but since I do not own a mac, I cannot confirm this.
