From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Fri, 03 Oct 2025 12:16:10 +0000
Message-ID: <433137.c3365464340@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3365464340
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the previous iterations was me expanding the 7zz build to a full 7zip build like done in debian etc which more closely matches p7zip with 7z.so etc but it was a lot of rebuilds and IIRC one thing needed fixing.

I'll see if I can get full 7zip added in a standalone PR first.
