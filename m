From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Tue, 16 Dec 2025 15:28:17 +0000
Message-ID: <470112.c3661127940@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3661127940
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simple fix may be just ensuring that we do a git fetch rather than trying to get a tarball or something. But the logs looked like we were using Git. But if that is the case how can it not be consistent unless the tag is being moved.

Do we know that the commit ID/hash has stayed the same?
