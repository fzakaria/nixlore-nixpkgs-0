From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: patch `tail` printing too few lines
Date: Mon, 03 Nov 2025 08:34:59 +0000
Message-ID: <457547.c3479416028@nixpkgs.nixlore.dev>
In-Reply-To: <457547@nixpkgs.nixlore.dev>
References: <457547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457547#issuecomment-3479416028
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tail` bug does seem pretty bad to me. Even just an argumentless invocation can sporadically print 9, or 2, or 0 lines when it should print 10, just testing on random files in my home directory.
