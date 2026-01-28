From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] espeak-ng: enable compat symlinks like before
Date: Wed, 28 Jan 2026 21:10:19 +0000
Message-ID: <484856.c3813950460@nixpkgs.nixlore.dev>
In-Reply-To: <484856@nixpkgs.nixlore.dev>
References: <484856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484856#issuecomment-3813950460
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be backported because it restores the program names of the espeak-ng package as it was in the previous NixOS release. IOW, this fixes a regression in NixOS 25.11.
