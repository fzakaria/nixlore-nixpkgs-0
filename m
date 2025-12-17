From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failures: many packages' src attribute have changed resulting in a mismatched hash
Date: Wed, 17 Dec 2025 19:37:50 +0000
Message-ID: <471498.c3666864310@nixpkgs.nixlore.dev>
In-Reply-To: <471498@nixpkgs.nixlore.dev>
References: <471498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471498#issuecomment-3666864310
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once cached, Hydra should never fail even if the entire rest of the internet suddenly fails as FODs are stored at https://tarballs.nixos.org/

The only failures should occur if the FOD cache is down for some reason, or during a version bump.
