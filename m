From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Tue, 12 Aug 2025 06:42:35 +0000
Message-ID: <432725.c3177916309@nixpkgs.nixlore.dev>
In-Reply-To: <432725@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#issuecomment-3177916309
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, I see, what's the error is. The current `gz-cmake` package didn't has `cppcheck`. So my current plan is to add this to `gz-make`, rebase the commits here on to the updated gz-make branch and look if it works.
