From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sword: fix cross-compile
Date: Mon, 10 Aug 2026 02:11:53 +0000
Message-ID: <549735.c5235142689@nixpkgs.nixlore.dev>
In-Reply-To: <549735@nixpkgs.nixlore.dev>
References: <549735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549735#issuecomment-5235142689
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my bad. I'm usually building the head of the Subversion trunk which has that bug fixed. I've pinged upstream for a new release (last release was Nov 2020 and is 90+ commits ago). For now I have disabled linking against zlib for Windows builds, with an updated branch force-pushed.
