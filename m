From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: pin electron to electron_39 to fix plugin loading
Date: Mon, 04 May 2026 19:06:21 +0000
Message-ID: <515504.c4373736184@nixpkgs.nixlore.dev>
In-Reply-To: <515504@nixpkgs.nixlore.dev>
References: <515504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515504#issuecomment-4373736184
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has gone through a sizable refactor since the last release, making a quick update to unstable difficult. However, upstream is still using electron_39 in the latest commit, so my guess is that the issue is still not fixed. I'll try it with electron_40 when I manage to compile the latest revision.
In the meantime, I think a working but insecure solution is acceptable, since people will be manually pinning to `electron_39` anyways.
