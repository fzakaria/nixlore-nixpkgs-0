From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Thu, 14 Aug 2025 17:34:59 +0000
Message-ID: <433732.r3121514699@nixpkgs.nixlore.dev>
In-Reply-To: <433732@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#pullrequestreview-3121514699
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first-time PR! We'll ask you for quite a few changes (it happens to most first-timers), so don't be alarmed. 

Importantly, you need to revert the changes where you remove `fetchFromGitLab` and download tarballs instead.
