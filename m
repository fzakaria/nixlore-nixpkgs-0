From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] [25.11] claude-code: 2.1.25 -> 2.1.81
Date: Mon, 23 Mar 2026 07:37:12 +0000
Message-ID: <502458.c4108587870@nixpkgs.nixlore.dev>
In-Reply-To: <502458@nixpkgs.nixlore.dev>
References: <502458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502458#issuecomment-4108587870
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the cherry-pick warnings:`release-25.11` was missing a few changes that landed on `master` before 2.1.25 but never got backported (sandbox support, shebang fixes, `DISABLE_INSTALLATION_CHECKS`), so the version bump cherry-picks ran into a few merge conflicts...
