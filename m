From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] openexr: 3.4.15 -> 3.4.18
Date: Tue, 17 Nov 2026 21:55:22 +0000
Message-ID: <587266.r5947258039@nixpkgs.nixlore.dev>
In-Reply-To: <587266@nixpkgs.nixlore.dev>
References: <587266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587266#pullrequestreview-5947258039
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the diff, looks generally reasonable, no obvious api breakage. built `openexr` on the major platforms, and built several reverse dependents (`libjxl`, `swayimg`, `openimageio`, `imagemagick`, `gst_all_1.gst-plugins-bad`) on x86_64-linux. seems fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
