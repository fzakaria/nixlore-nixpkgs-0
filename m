From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: force common system libs
Date: Sat, 28 Nov 2026 07:45:02 +0000
Message-ID: <592823.r6096607571@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823#pullrequestreview-6096607571
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested a bit, the changes to `buildGoModule` seem to work well and check out. I also tried static linking, which seemed to work fine (except for unrelated dep failures). I'd be happy to start with this set of tags to begin, and expand as we find more in the wild -- it looks like others have found some good techniques to find modules that vendor.

Haven't looked at the changes to the packages themselves.

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
