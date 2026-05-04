From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: fix desktop entry wrapper
Date: Mon, 04 May 2026 06:04:56 +0000
Message-ID: <514596.c4368655384@nixpkgs.nixlore.dev>
In-Reply-To: <514596@nixpkgs.nixlore.dev>
References: <514596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514596#issuecomment-4368655384
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change exports `APPIMAGE` in the wrapper so Anytype picks the wrapper path when it generates `anytype.desktop`. This should keep the upstream behavior and make launches from desktop entry work.

So, now that the local app-created desktop file is not being created, should we still export this?
