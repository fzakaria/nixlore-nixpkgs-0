From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: correct esbuild symlink name on Darwin
Date: Wed, 24 Jun 2026 16:16:33 +0000
Message-ID: <534989.c4791383295@nixpkgs.nixlore.dev>
In-Reply-To: <534989@nixpkgs.nixlore.dev>
References: <534989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534989#issuecomment-4791383295
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use pinchflat myself. I ran into this while running `nixpkgs-review` for #533878: that PR changes `apprise` (which pinchflat wraps), so pinchflat gets rebuilt and fails on Darwin in the review. That isn't caused by #533878; it's a pre-existing build failure on Darwin that this PR fixes.
