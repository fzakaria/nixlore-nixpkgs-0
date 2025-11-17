From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Mon, 17 Nov 2025 17:06:25 +0000
Message-ID: <457987.c3542977372@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#issuecomment-3542977372
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added testing based on pulling options from jellyfin to verify setting values.

Still got to do these:
>     * The old `encoding.xml` shouldn't just be deleted. Either make it clear (ex: cfg option `overwriteHardwareXml`) or make a backup copy of the old file
> 
>     * The tradeoffs should be documented: Either changing settings from jellyfin won't work anymore, or they will work until the next restart (which is it?)
