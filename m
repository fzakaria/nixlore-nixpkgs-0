From: "jovandeginste" <jovandeginste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payme: 1.2.4 -> 1.3.1
Date: Mon, 09 Nov 2026 14:23:46 +0000
Message-ID: <585464.c6742427391@nixpkgs.nixlore.dev>
In-Reply-To: <585464@nixpkgs.nixlore.dev>
References: <585464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585464#issuecomment-6742427391
X-GitHub-Login: jovandeginste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump was necessary - apparently, go 1.27(?) changed their PNG compression, which failed the tests.
