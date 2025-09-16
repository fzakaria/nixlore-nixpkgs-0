From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_radarr_5.26.2.10099_=E2=86=92_5.27.5.10198?=
Date: Tue, 16 Sep 2025 10:35:24 +0000
Message-ID: <443036.c3297591146@nixpkgs.nixlore.dev>
In-Reply-To: <443036@nixpkgs.nixlore.dev>
References: <443036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443036#issuecomment-3297591146
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nyanloutre, since switching to source builds in #384974, I don't think that the `updateScript` works any more. Or, at least, the upstream commits for .Net 8 support don't apply cleanly as patches any more. I expect that vendoring and fixing those patches might be a pain in the neck, but do you have an alternate solution?

It looks like the upstream [just bumped .Net 6 to 8](https://github.com/Radarr/Radarr/commit/2235823af313ea1f39fd1189b69a75fc5d380c41) in their main `develop` branch, so perhaps we can wait for their next release? I just don't know what the release schedule looks like.
