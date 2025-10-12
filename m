From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ruby_{3_1,3_2}: drop
Date: Sun, 12 Oct 2025 16:51:47 +0000
Message-ID: <451385.c3394907619@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385#issuecomment-3394907619
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why `autoPatchelfHook` stopped being able to find `ncurses` with the Ruby change, but fixed. This should be good to go now.
