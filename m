From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didder: Fix unreproducible build
Date: Thu, 03 Dec 2026 15:05:35 +0000
Message-ID: <597073.c7382548790@nixpkgs.nixlore.dev>
In-Reply-To: <597073@nixpkgs.nixlore.dev>
References: <597073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597073#issuecomment-7382548790
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix was to set the date to a constant. I have seen in other parts of nixpkgs that the default should be the Unix epoch, so I did that. If another date is preferred (eg the date the version released), please let me know
