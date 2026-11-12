From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gts: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 12 Nov 2026 20:44:36 +0000
Message-ID: <587287.r5881734881@nixpkgs.nixlore.dev>
In-Reply-To: <587287@nixpkgs.nixlore.dev>
References: <587287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587287#pullrequestreview-5881734881
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks fine- the only differences in the binaries is in the store paths of the linked `libgts` libraries, so I wouldn't expect this to break anything.  Slightly spooky to throw a rebuild like this in right before the 26.11 branch off.

Reviewed-by: coolcuber <coolcuber@users.noreply.github.com>
