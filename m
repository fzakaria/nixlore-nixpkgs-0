From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidfun: remove
Date: Fri, 19 Dec 2025 21:23:59 +0000
Message-ID: <472515.c3676672928@nixpkgs.nixlore.dev>
In-Reply-To: <472515@nixpkgs.nixlore.dev>
References: <472515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472515#issuecomment-3676672928
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extra note: I first came here to fix liquidfun's `src`. There's no reason for it to be a `requireFile`. However, once I did the package didn't build and once I figured out how long it had been since this package didn't build, it became clear that it should just be removed.

You can get the src (to confirm it doesn't build) by running `nix-prefetch-url https://github.com/google/liquidfun/releases/download/v1.1.0/liquidfun-1.1.0.tar.gz`
