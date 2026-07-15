From: "akrito" <akrito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.3.0
Date: Wed, 15 Jul 2026 17:05:36 +0000
Message-ID: <542063.c4983283435@nixpkgs.nixlore.dev>
In-Reply-To: <542063@nixpkgs.nixlore.dev>
References: <542063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542063#issuecomment-4983283435
X-GitHub-Login: akrito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible regressions:
1. After applying the overlay above, I'm no longer able to use keyboard shortcuts to change the screen brightness, but brightnessctl still works as expected.
2. My internal audio device and mic are no longer detected. I am able to use audio, but cannot change the volume, either through volume keys or settings panels.

Edit: updating to the latest rev and hash fixed both issues; thanks!
