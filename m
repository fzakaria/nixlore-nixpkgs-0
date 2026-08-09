From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] stremio-linux-shell: 1.1.4 -> 1.2.0
Date: Sun, 09 Aug 2026 10:14:30 +0000
Message-ID: <550724.r4891102474@nixpkgs.nixlore.dev>
In-Reply-To: <550724@nixpkgs.nixlore.dev>
References: <550724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550724#pullrequestreview-4891102474
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that the package builds on `x86_64-linux`
- Verified that playing video works on `x86_64-linux`
- Verified that logging in and then playing video works on `x86_64-linux`
- Verified that the new Discord rich presence feature works on `x86_64-linux`
  - For this to work, Discord needs to be started _before_ Stremio and "Activity Privacy → Share my Activity" needs to be activated.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: thunze <thunze@users.noreply.github.com>
