From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: ebook-edit and ebook-viewer do not run
Date: Sat, 27 Sep 2025 13:17:18 +0000
Message-ID: <445670.c3341704678@nixpkgs.nixlore.dev>
In-Reply-To: <445670@nixpkgs.nixlore.dev>
References: <445670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445670#issuecomment-3341704678
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on nixpkgs 25.11.20250708.9807714 but it was fixed afterwards. As far as i can see it's fixed in https://github.com/NixOS/nixpkgs/commit/e643668fd71b949c53f8626614b21ff71a07379d. Though i have noticed a stack trace when closing the epub reader for the very very first time (clean home dir)
