From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi-ffmpeg-codecs: 123075 -> 0-unstable-2026-05-18 and adapt update script to new versioning scheme
Date: Tue, 18 Aug 2026 13:29:22 +0000
Message-ID: <547639.c5328867464@nixpkgs.nixlore.dev>
In-Reply-To: <547639@nixpkgs.nixlore.dev>
References: <547639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547639#issuecomment-5328867464
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although there is some controversy, upgrading vivaldi-ffmpeg-codecs is necessary. NixOS 26.05 still has av_dynamic_hdr_smpte2094_app5_to_t35 missing causing crash bug. Does everyone agree to backport this PR? Any other adjustments needed?
