From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sat, 03 Oct 2026 00:58:10 +0000
Message-ID: <569631.r5398233107@nixpkgs.nixlore.dev>
In-Reply-To: <569631@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#pullrequestreview-5398233107
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mixing up `doCheck` and `doInstallCheck` (half of which may be my fault, but it's definitely worse here).
