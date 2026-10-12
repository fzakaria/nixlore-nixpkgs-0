From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orc: fix cross compilation
Date: Mon, 12 Oct 2026 23:59:25 +0000
Message-ID: <572615.c6134930392@nixpkgs.nixlore.dev>
In-Reply-To: <572615@nixpkgs.nixlore.dev>
References: <572615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572615#issuecomment-6134930392
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, but there's a better way to still have buildDevDoc enabled when cross compiling as long as an emulator is available, by using mesonEmulatorHook. I've opened #573421 for that.
Please feel free to take a look at that PR, especially if you used some other cross compilation target.
