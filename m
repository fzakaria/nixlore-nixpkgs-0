From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper: Also define `RC<suffix>`
Date: Thu, 22 Jan 2026 13:38:02 +0000
Message-ID: <482391.c3784469427@nixpkgs.nixlore.dev>
In-Reply-To: <482391@nixpkgs.nixlore.dev>
References: <482391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482391#issuecomment-3784469427
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know of any bintools that ship `rc`?  Do you think we should symlink `rc` in the wrapper in the same way cc-wrapper does `cc` -> gcc/clang?

Edit: I did look into this before and couldn't really find any evidence of `rc` being used in the same way as `cc`.
