From: "xDAN7" <xDAN7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-profiles: init at 1.4.357.0
Date: Sat, 15 Aug 2026 18:02:12 +0000
Message-ID: <553001.c5303528249@nixpkgs.nixlore.dev>
In-Reply-To: <553001@nixpkgs.nixlore.dev>
References: <553001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553001#issuecomment-5303528249
X-GitHub-Login: xDAN7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @HigherOrderLogic for the first review. I also changed `rev` to `tag` (it seems to be preferred), and after a few iterations, I was able to cut postPatch from four to one substituteInPlace by using a real venv with system packages instead of trying to bypass the venv.

Ready for review.
