From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.paddle{ocr,x}: various improvements
Date: Thu, 01 Jan 2026 16:03:28 +0000
Message-ID: <475820.c3703852792@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820#issuecomment-3703852792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the large amount of rebuilding due to datasets? Is it necessary?

Indeed it seems so, and it is not even necessary for this PR :) (I had a messy rebase after `staging-next` got merged). Here's the update of it anyway:

- https://github.com/NixOS/nixpkgs/pull/475935
