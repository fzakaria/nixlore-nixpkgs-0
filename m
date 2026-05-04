From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_torrent7z_1.3_=E2=86=92_REMOVE?=
Date: Mon, 04 May 2026 16:18:05 +0000
Message-ID: <516555.c4372624992@nixpkgs.nixlore.dev>
In-Reply-To: <516555@nixpkgs.nixlore.dev>
References: <516555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516555#issuecomment-4372624992
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 7zip has had a [security vulnerability](https://nvd.nist.gov/vuln/detail/CVE-2025-0411) in the meantime, with a CVE score of 7 (HIGH).

NB: that's a windows-only bug and we don't even officially support windows.
But yes, we should probably drop this package in any case since it hasn't seen updates in 4 years (and likely has other security-sensitive issues). Feel free to send a PR.
