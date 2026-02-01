From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Sun, 01 Feb 2026 15:13:47 +0000
Message-ID: <427528.c3831183294@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3831183294
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not true, see https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2605.section.md?plain=1#L103. I will nontheless improve the documentations and instructions (see #483534) once enableHardening is merged.

My apologies, I stand corrected regarding the release notes. Not sure how I missed this in my original reading.


Still, the rest of the argument still stands: it should be possible to opt these changes completely. Deliberately breaking User setups to force feedback is not okay
