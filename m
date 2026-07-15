From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Wed, 15 Jul 2026 06:21:44 +0000
Message-ID: <449925.c4977524440@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#issuecomment-4977524440
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GiggleSquid, I've got an updated package ready against current upstream, including fixes for the runtime command paths. I omitted `raspinfo` because it assumes Raspberry Pi OS, and left existing `libraspberrypi` consumers alone.

Would you prefer to update this PR, or are you happy for me to open a replacement? I'll credit this PR and @SFrijters' review work.
