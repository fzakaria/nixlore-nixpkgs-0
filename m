From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: revert `hwRender` option
Date: Tue, 24 Mar 2026 09:21:49 +0000
Message-ID: <502952.c4116632408@nixpkgs.nixlore.dev>
In-Reply-To: <502952@nixpkgs.nixlore.dev>
References: <502952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502952#issuecomment-4116632408
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I must say is that my PR was intended to address the issue where kmscon was occupying the DRM and preventing the GUI from launching, but this issue has now been resolved by kmscon-launch-gui.
