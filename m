From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-bin: init at 4.3.0
Date: Sun, 29 Nov 2026 18:56:29 +0000
Message-ID: <590994.r6104302656@nixpkgs.nixlore.dev>
In-Reply-To: <590994@nixpkgs.nixlore.dev>
References: <590994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590994#pullrequestreview-6104302656
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tend to find it easier to work with derivations where conditionals over what operating system is hosting are pushed as far inward as possible with the least difficulty occuring around string-level manipulation or adding stuff to build inputs conditionally.

That said, if this works for you, you're the one signing up to maintain it. I know of no reason why this should not be allowed.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
