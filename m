From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Sun, 01 Nov 2026 12:53:12 +0000
Message-ID: <581031.c6558205785@nixpkgs.nixlore.dev>
In-Reply-To: <581031@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#issuecomment-6558205785
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the touch bar patch, I'll keep that around locally for my mac but will report it upstream. I pulled your changes into my commits and added you as co-author.

On top of yours I made a few more Darwin tweaks: it now builds in a strict sandbox, the Linux-only build inputs stay off Darwin, and the binary lives inside `Herdr.app`.
