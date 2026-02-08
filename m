From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gemini-cli-bin_0.25.0_=E2=86=92_0.27.3?=
Date: Sun, 08 Feb 2026 03:25:26 +0000
Message-ID: <488105.c3866043682@nixpkgs.nixlore.dev>
In-Reply-To: <488105@nixpkgs.nixlore.dev>
References: <488105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488105#issuecomment-3866043682
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.
I had noticed the update failure a week ago, which was caused by an upstream configuration refactor that renamed `disable` to `enable`.
Since the `substituteInPlace` is a workaround, I was trying to confirm whether it was still necessary given the recent upstream changes. However, I didn't get a response and couldn't successfully trigger the auto-update in my environment to verify.
For now, I'd like to remove the workaround from lines 37-41 and update line 35 to match the new configuration.
Would you mind helping me verify whether the auto-update remains disabled after I remove the workaround and update the package?
