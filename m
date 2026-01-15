From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 18:20:28 +0000
Message-ID: <479767.c3756258181@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#issuecomment-3756258181
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review-gha still fails, so the memory requirements really seem to be higher. I don't have the time at the moment to directly compare before and after. 

It would be great if we could fix this, since this will probably also prevent the update scripts of the `oss` packages from running and make reviewing IDE updates harder, but I'd still rather merge this to fix the cursor and scaling issues.
