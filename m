From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: split (only) man output
Date: Mon, 09 Feb 2026 12:53:57 +0000
Message-ID: <488708.c3871540776@nixpkgs.nixlore.dev>
In-Reply-To: <488708@nixpkgs.nixlore.dev>
References: <488708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488708#issuecomment-3871540776
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already the default, as evidenced by the 0 rebuilds.

Yes but in case someone else will try to split the outputs in the future, this change will make it easier for them to avoid this. Using `outputs = ["out", "man", "dev"]` doesn't make the build fail, but the `pkg-config` files generated are wrong, and this is something that might be hard to notice.
