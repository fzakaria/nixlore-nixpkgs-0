From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Stable_version:_zapzap_6.5.2.1_=E2=86=92_7.5.1?=
Date: Sat, 21 Nov 2026 18:22:47 +0000
Message-ID: <591260.c7067210757@nixpkgs.nixlore.dev>
In-Reply-To: <591260@nixpkgs.nixlore.dev>
References: <591260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591260#issuecomment-7067210757
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zapzap changelog was created recently so we don't have details of the breaking or not changes when switching to 7.0.
So updating to the latest version is probably not following nixpkgs guidlines.
Moreover, we will get a new nixos release (26.11 in just 9 days).
So I do not think it is worth opening a backport PR, testing, and finding committer attention for just 9 days.
I favor waiting a bit more and letting the NixOS release cycle include the zapzap update.

To summarize, I am not deeply against updating Zapzap in NixOS 26.05, as nothing depends on it,it so it is not that risky, but in my opinion, it is not worth the work since we can just wait for the next NixOS release.
Please let me know if you agree or not.
