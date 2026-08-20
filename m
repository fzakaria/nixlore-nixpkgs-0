From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 151.0.7922.137 -> 151.0.7922.169
Date: Thu, 20 Aug 2026 14:39:17 +0000
Message-ID: <554479.c5357420098@nixpkgs.nixlore.dev>
In-Reply-To: <554479@nixpkgs.nixlore.dev>
References: <554479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554479#issuecomment-5357420098
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what happened, but the VM test (`nixosTests.chromium`) no longer passes. I could have sworn it did pass yesterday just before I merged it. https://chromium-review.googlesource.com/c/chromium/src/+/8257374 is the culprit.

Either way, this will be a channel-blocker for `nixos-unstable`. I'll send a fix shortly. Will have to decide between a hotfix in the VM test itself or a revert of https://chromium-review.googlesource.com/c/chromium/src/+/8257374.
