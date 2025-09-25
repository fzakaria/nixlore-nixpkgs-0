From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Thu, 25 Sep 2025 00:06:01 +0000
Message-ID: <443639.c3331115986@nixpkgs.nixlore.dev>
In-Reply-To: <443639@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#issuecomment-3331115986
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to make it work with sandboxing. Also the build failure on x86_64-darwin is because of `nodejs`, which I have no idea why is built in the first place instead of being downloaded from cache.
