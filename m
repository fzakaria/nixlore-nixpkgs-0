From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.56.0 -> 1.57.0
Date: Fri, 12 Dec 2025 05:22:04 +0000
Message-ID: <469991.c3644962948@nixpkgs.nixlore.dev>
In-Reply-To: <469991@nixpkgs.nixlore.dev>
References: <469991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469991#issuecomment-3644962948
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now works with chromium.

Seems that playwright wants chrome to be in `chrome-linux64` and not `chrome-linux`, was a bit confused about where to change this path, but I figured it out.
