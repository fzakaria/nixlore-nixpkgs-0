From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.etc.overlay: handle case where bind mount is a symlink
Date: Mon, 29 Sep 2025 04:07:57 +0000
Message-ID: <437424.c3344783910@nixpkgs.nixlore.dev>
In-Reply-To: <437424@nixpkgs.nixlore.dev>
References: <437424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437424#issuecomment-3344783910
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not all that useful since we have the writable overlay `etc` now. My interest in this somewhat predates that.

Not sure if there are other reasons to have mounts over symlinks in `etc`, but still I think it does no harm to cover that case.
