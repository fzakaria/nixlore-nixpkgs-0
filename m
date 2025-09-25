From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: fix wrapper
Date: Thu, 25 Sep 2025 16:29:35 +0000
Message-ID: <445277.c3334983972@nixpkgs.nixlore.dev>
In-Reply-To: <445277@nixpkgs.nixlore.dev>
References: <445277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445277#issuecomment-3334983972
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If glib is there, but not at inputs at the top, and in this patch you add coreutils and gnugrep, why are we needing to place gnugrep and coreutils at the top, if glib doesn't need to be there?

I'm just wondering.. if it's not needed, it's 2 extra lines not needed (if it's true)?
