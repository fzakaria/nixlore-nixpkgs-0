From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.15.0 -> 9.16.0
Date: Fri, 16 Oct 2026 06:54:22 +0000
Message-ID: <573023.r5544054487@nixpkgs.nixlore.dev>
In-Reply-To: <573023@nixpkgs.nixlore.dev>
References: <573023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573023#pullrequestreview-5544054487
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Calibre also adds 2 extra dependencies to it's `bypy` build system (`libyuv` and `dav1d`) in this release. However, the aren't referenced anywhere I can see apart from being there, and are added as `propagatedBuildInputs` of `libavif`, so all should be well. Thank you so much for the update! Everything looks good to me.

Reviewed-by: sempiternal-aurora <sempiternal-aurora@users.noreply.github.com>
