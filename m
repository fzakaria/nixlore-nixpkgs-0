From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Sun, 07 Jun 2026 17:47:45 +0000
Message-ID: <505715.c4643448352@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#issuecomment-4643448352
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After the next rebase this might need some more testing, because upstream disables certain features in the official builds, and I'm not sure how they implemented it (as part of build scripts or the core code itself).

I checked upstream, there is no build-script flag disabling Pro/features in official builds

The release workflow only injects version + APPCENTER_SECRET; DOMAIN/API_DOMAIN are defaults from base.xcconfig and end up in Info.plist

I rebased on top of master and update the build steps, I've been testing for a bit and everything seems fine, let me know if you spot any issues

https://github.com/user-attachments/assets/f65bb615-7e9b-416e-8cfb-d6e0babdf83c

https://github.com/user-attachments/assets/d85c4a7c-5bac-4c66-b263-04a227feacc3

I also tested the activation (with a dummy server) and the logic for unlocking (and locking) features works

https://github.com/user-attachments/assets/1d7a290a-94d5-4299-aead-8c1da38ffe4c

https://github.com/user-attachments/assets/f0470dba-50b8-4d3b-b22d-9961c6690c94
