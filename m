From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.57.04 -> 615.71.09
Date: Wed, 09 Sep 2026 21:26:53 +0000
Message-ID: <561660.c5608979993@nixpkgs.nixlore.dev>
In-Reply-To: <561660@nixpkgs.nixlore.dev>
References: <561660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561660#issuecomment-5608979993
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for me this driver release appears to have broken suspend, so I'll be rolling back to 610.

Specifically it is logging `nvidia-modeset: WARNING: GPU:0: Lost display notification (0:0x00000000); continuing.` on resume and then fails to continue resuming.
