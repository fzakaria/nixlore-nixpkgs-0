From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ndi-6
Date: Fri, 12 Sep 2025 08:52:23 +0000
Message-ID: <437690.c3284366207@nixpkgs.nixlore.dev>
In-Reply-To: <437690@nixpkgs.nixlore.dev>
References: <437690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437690#issuecomment-3284366207
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is due to NDI making an update to the package and shipping it with the same download link.
This will be fixed by [this commit](https://github.com/NixOS/nixpkgs/pull/441672/commits/5a2d3d44dfa863a806d9746eecf249bb16502fd1).

It would really help if the minor version could be fixed in the download link at least...
