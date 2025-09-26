From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geos: 3.13.1 -> 3.14.0
Date: Fri, 26 Sep 2025 13:07:05 +0000
Message-ID: <445802.c3338651677@nixpkgs.nixlore.dev>
In-Reply-To: <445802@nixpkgs.nixlore.dev>
References: <445802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445802#issuecomment-3338651677
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the 500 build failures expected?

No, most of these failures are *probably* false negative, linked with a gdal update that is on master but not yet on unstable. I'll wait, rebase and test again.
