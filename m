From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 10:18:15 +0000
Message-ID: <427541.c3112898888@nixpkgs.nixlore.dev>
In-Reply-To: <427541@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#issuecomment-3112898888
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appear to have run into with issue with the NixOS test (only) on `aarch64-linux`, but I can’t judge whether it is even related to this change

This is unrelated to the original contents of this PR. There seems to be a race condition where the ACLs for /dev/dri/card0 do not get set up properly and thus the Xserver fails to start, but I haven't yet been able to pinpoint the issue.
