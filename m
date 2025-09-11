From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uradvd: init at 0-unstable-2025-08-16
Date: Thu, 11 Sep 2025 11:53:09 +0000
Message-ID: <441481.c3280198609@nixpkgs.nixlore.dev>
In-Reply-To: <441481@nixpkgs.nixlore.dev>
References: <441481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441481#issuecomment-3280198609
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra  Thanks for the review, but I think I'll leave the former as it is; your suggestion breaks the build, as the three variables are lacking without it.

Mind to share why one should not recycle `pname` in the repo section though?
