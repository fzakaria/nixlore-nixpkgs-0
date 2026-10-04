From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] metube: init at 2026.04.09
Date: Sun, 04 Oct 2026 13:31:14 +0000
Message-ID: <508774.r5406434965@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774#pullrequestreview-5406434965
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works nicely!

I tested the package without rebasing/updating, so with yt-dlp version `2026.03.17`, which is unable to download from YouTube. But other sources work, so I assume this is only due to the old nixpkgs/yt-dlp. I can retry with later deps if needed.

I had to create the downloads folder manually when not using the default `/var/lib/metube`, but the systemd.tmpfiles looks fine, so I guess it was some issue with permissions on my side.

Reviewed-by: NicoWeio <NicoWeio@users.noreply.github.com>
