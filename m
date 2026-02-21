From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix runtime dependencies
Date: Sat, 21 Feb 2026 07:22:56 +0000
Message-ID: <492624.c3938356761@nixpkgs.nixlore.dev>
In-Reply-To: <492624@nixpkgs.nixlore.dev>
References: <492624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492624#issuecomment-3938356761
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we build it from the source, shouldn't it be added to the path instead ? 

IMO, using autopatchelfhook is used when dealing with pre complied binaries, don't you think ?
