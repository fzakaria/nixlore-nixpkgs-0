From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shapelib: fix build with gcc 15
Date: Fri, 26 Dec 2025 07:28:47 +0000
Message-ID: <474015.c3692341585@nixpkgs.nixlore.dev>
In-Reply-To: <474015@nixpkgs.nixlore.dev>
References: <474015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474015#issuecomment-3692341585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a really simple patch, just renaming an identifier from `bool` to `boolean`.  (as `bool` is in the process of becoming a keyword)
