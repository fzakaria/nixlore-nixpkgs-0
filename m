From: "cvandesande" <cvandesande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/swapDevices: randomEncryption swap times out at boot with SYSTEMD_READY=0
Date: Tue, 26 May 2026 10:30:00 +0000
Message-ID: <524389.c4543419223@nixpkgs.nixlore.dev>
In-Reply-To: <524389@nixpkgs.nixlore.dev>
References: <524389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4543419223
X-GitHub-Login: cvandesande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer reproduce the timeout. Best guess, race condition that was very easy to reproduce for a time after the kernel bump from 7.0.9 to 7.0.10.  As I tried to narrow the cause, the issue vanished and even if I rollback/forward I can no longer reproduce the issue.
