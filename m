From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_session-desktop_1.15.2_=E2=86=92_1.16.10?=
Date: Tue, 23 Sep 2025 07:03:53 +0000
Message-ID: <445153.c3322687217@nixpkgs.nixlore.dev>
In-Reply-To: <445153@nixpkgs.nixlore.dev>
References: <445153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445153#issuecomment-3322687217
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to make it build from source, but it has become more difficult than I expected. If I cannot make it work by today, I will open a draft PR.

~~There is a very serious problem of version tagging in the upstream right now. Apparently session-desktop 1.16.10 depends on libsession-util-nodejs 0.5.6, **but the GitHub release assets of 0.5.6 does not match the source code tagged v0.5.6**. This makes me have to build based on some unstable commits, which makes an update script almost impossible for now.~~ Nevermind, it actually depends on libsession-util-nodejs 0.5.5.
