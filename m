From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: Chromium and WebKit are broken
Date: Mon, 06 Apr 2026 05:54:57 +0000
Message-ID: <507112.c4190578069@nixpkgs.nixlore.dev>
In-Reply-To: <507112@nixpkgs.nixlore.dev>
References: <507112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507112#issuecomment-4190578069
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out that the problematic env var is `TMPDIR`. I still have no clue why the bug is happening, but I am closing this issue because it is not related to playwright.
