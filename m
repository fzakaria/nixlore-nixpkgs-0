From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Thu, 07 Aug 2025 23:25:35 +0000
Message-ID: <426971.c3166119126@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#issuecomment-3166119126
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so even if we had a proper fix available now, any change to `gem-post-build.rb` would force a rebuild of 2290 packages (measured on x86_64-linux) and would need to go through `staging`. So we’d want to merge this first anyway.
