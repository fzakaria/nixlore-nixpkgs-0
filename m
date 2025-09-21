From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sun, 21 Sep 2025 23:24:21 +0000
Message-ID: <444217.c3316336479@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3316336479
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app icon on macOS is now fixed. Tested by running `open -n result/Applications/Graphest.app`.

Not sure whether `autoSignDarwinBinariesHook` is actually necessary here, but I see other packages do that.
