From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: fix hijack and zpoline when building in parallel
Date: Wed, 06 Aug 2025 23:52:26 +0000
Message-ID: <431486.r3094653386@nixpkgs.nixlore.dev>
In-Reply-To: <431486@nixpkgs.nixlore.dev>
References: <431486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431486#pullrequestreview-3094653386
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks reasonable given that it is a semi-upstream patch. In any other case I probably would have asked why dependency tracking isn't being done properly.

aarch64 builds fine as well, not that anything else would be expected.

Reviewed-by: timschumi <timschumi@users.noreply.github.com>
