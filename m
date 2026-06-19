From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packaging CUPS v3
Date: Fri, 19 Jun 2026 08:09:28 +0000
Message-ID: <533054.c4749709238@nixpkgs.nixlore.dev>
In-Reply-To: <533054@nixpkgs.nixlore.dev>
References: <533054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533054#issuecomment-4749709238
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The color type 6 error seems like an alpha channel ptoblem. I suspect the program requires libpng as an optional dependency. 

Edit: it seems I was probably right: https://github.com/michaelrsweet/pdfio/blob/master/INSTALL.md#requirements
libwebp is also recommended.
