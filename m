From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 17:00:18 +0000
Message-ID: <445447.c3391229552@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3391229552
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Process-wise in https://github.com/NixOS/nixpkgs/pull/394444 I observed a few `cmake-4` failures in `staging`. From the replies to it made me think that the main problem was lack of a separate job set. I assumed the plan was to fix all fallout in `staging-next`. It did not happen.

To make future communications slightly smoother I suggest a heads-up post in a place where more people read the announcement (say, on a discourse instance) might have gotten at least a few helping hands (that is also a great place showcasing how a typical fix would look like). At least I would try to fix all my breakages before they hit `master` instead of assuming somebody else would.
