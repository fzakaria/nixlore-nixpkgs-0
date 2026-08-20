From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokego: init at 0.5.2
Date: Thu, 20 Aug 2026 21:45:28 +0000
Message-ID: <554818.r4987675777@nixpkgs.nixlore.dev>
In-Reply-To: <554818@nixpkgs.nixlore.dev>
References: <554818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554818#pullrequestreview-4987675777
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would normally say `versionCheckHook` would be nice, but it looks like the `--version` arg doesn't work properly (I just get a blank output).  Out of curiosity, when you run `nix-shell -A pokego`, do you get an error?  I do, but that's through no fault of this package.  Just wondering if this is happening on other machines as well.

Reviewed-by: coolcuber <coolcuber@users.noreply.github.com>
