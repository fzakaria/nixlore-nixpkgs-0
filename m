From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: fix launch failure with EGL-only glew
Date: Wed, 08 Jul 2026 13:50:48 +0000
Message-ID: <539294.c4915492057@nixpkgs.nixlore.dev>
In-Reply-To: <539294@nixpkgs.nixlore.dev>
References: <539294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539294#issuecomment-4915492057
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply. I’m also puzzled as to why such a major change was merged into a minor 2.3 release, especially since it broke many downstream applications.

That said, I believe this fix is mergeable for our purposes. If we eventually decide to add the patch back, I’d be more than happy to revert those changes.
