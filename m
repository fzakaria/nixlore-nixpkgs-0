From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 6.18.3: MT7925 WiFi driver missing (regression from 6.18.2)
Date: Sat, 28 Feb 2026 11:28:43 +0000
Message-ID: <477924.c3977034794@nixpkgs.nixlore.dev>
In-Reply-To: <477924@nixpkgs.nixlore.dev>
References: <477924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477924#issuecomment-3977034794
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong, the message above clearly shows the driver was loaded but failed to own the firmware. This is a different issue.

Also, the OP just doesn't know that kmods live under a different path on nixos (not at `/lib/modules`) - thus failed to diagnose properly.
