From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make ffmpeg overridable
Date: Wed, 03 Dec 2025 08:53:18 +0000
Message-ID: <467015.c3605736513@nixpkgs.nixlore.dev>
In-Reply-To: <467015@nixpkgs.nixlore.dev>
References: <467015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467015#issuecomment-3605736513
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I slightly dislike how ffmpeg is treated so specially, the override examples already published at https://discourse.nixos.org/t/no-longer-able-to-override-beets-ffmpeg-build/72659/ are not good enough? What if we'll revert this? I also made an effort https://github.com/NixOS/nixpkgs/pull/452540 (https://github.com/NixOS/nixpkgs/commit/d871c165c52d7881b94bb78e772172e047547371 in particular), to document how to override `beets`. Maybe the examples there should be improved for the top-level `beets`?
