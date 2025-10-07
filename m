From: "jkasten2" <jkasten2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pamixer
Date: Tue, 07 Oct 2025 04:29:41 +0000
Message-ID: <449068.c3375151908@nixpkgs.nixlore.dev>
In-Reply-To: <449068@nixpkgs.nixlore.dev>
References: <449068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449068#issuecomment-3375151908
X-GitHub-Login: jkasten2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MisileLab It seems PR https://github.com/NixOS/nixpkgs/pull/449312 fixes this issue.

PR isn't not merged yet but I tried out commit e40c5a6f86fb82f1fba3148e8a24325f0096213b, listed in the PR, and it fixed this build error for me.
