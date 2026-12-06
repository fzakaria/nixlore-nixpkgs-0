From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sun, 06 Dec 2026 15:31:23 +0000
Message-ID: <515601.c7459921632@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7459921632
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My preference would be to merge it now with the current pinned FreePG revision and update the patches once the official GnuPG 2.5.24 patch set is tagged. The _experimental suffix makes the status of this package clear to users, and we can make further adjustments as the FreePG patches mature.

My preference is to wait for the 2.5.24 patches, but I agree with you that `_experimental` enables this path, so this is a reasonable compromise.

I'd like some time to review the details first. Are you ok with me force-pushing to your PR in case fixes are needed?
