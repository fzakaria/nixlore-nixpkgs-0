From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Thu, 06 Nov 2025 05:17:18 +0000
Message-ID: <449037.c3495116267@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#issuecomment-3495116267
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More discussion on the wrapper script is here: https://github.com/gradle/gradle/issues/16110

I fear merging this for 25.11 will break Java stuff FWIW (if we let the daemon sneak in if users provide --no-daemon), so probably good to leave as a draft until after branchoff.
