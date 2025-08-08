From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Fri, 08 Aug 2025 22:25:12 +0000
Message-ID: <432001.c3169443777@nixpkgs.nixlore.dev>
In-Reply-To: <432001@nixpkgs.nixlore.dev>
References: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001#issuecomment-3169443777
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems best to disable or fix the rqbit variant sooner rather than later, so that fewer users accidentally pin the wrong hash in their FOD expressions.
The fix will have to be a "breaking fix" for those who have recorded the wrong hash.

What's a good fix? I suppose the script for rqbit could flatten one directory in $out? Or maybe something could be done with a flag?
