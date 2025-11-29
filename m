From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: use official Gradle wrapper
Date: Sat, 29 Nov 2025 06:27:34 +0000
Message-ID: <449037.c3591042145@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037#issuecomment-3591042145
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing the third set of reverse dependency nixpkgs Java builds overnight with the new libexec based gradlew location. All the passthru tests worked, so I don't foresee breakage.

The really nice thing about this new location is we don't have to touch the wrapper at all except for the shebang.

Edit: similar result, builds look mostly fine with the same ones failing. I think this is ready.
