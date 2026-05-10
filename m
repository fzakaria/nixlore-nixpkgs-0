From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Sun, 10 May 2026 16:10:29 +0000
Message-ID: <518688.c4415737123@nixpkgs.nixlore.dev>
In-Reply-To: <518688@nixpkgs.nixlore.dev>
References: <518688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518688#issuecomment-4415737123
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to a change in imagemagick.

Dealt with on unstable by: https://github.com/NixOS/nixpkgs/pull/516066
Backport for 25.11: https://github.com/NixOS/nixpkgs/pull/518741
Could you test this backport?
