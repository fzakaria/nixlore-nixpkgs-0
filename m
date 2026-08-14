From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport to Stable: noctalia 5.0.x
Date: Fri, 14 Aug 2026 15:31:29 +0000
Message-ID: <552651.c5295134162@nixpkgs.nixlore.dev>
In-Reply-To: <552651@nixpkgs.nixlore.dev>
References: <552651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552651#issuecomment-5295134162
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the interest! i think there's a few issues with backporting this now. since it's still in beta new releases are frequent (roughly weekly) so we'd be committing to backporting each beta bump, and neither me nor @pyrox0 actually run stable, so we also can't meaningfully test/maintain the package on stable.

if you're using stable and would like to test out v5, you can pull it from unstable via an overlay or use the noctalia flake input (if you're using flakes). i think we can revisit/reopen this once a stable release comes out, especially if you (or anyone) would like to maintain the stable package.
