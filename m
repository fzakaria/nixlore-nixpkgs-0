From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotool: 2.1.1 -> 2.2.0-a4
Date: Fri, 10 Oct 2025 21:48:54 +0000
Message-ID: <450680.c3392404641@nixpkgs.nixlore.dev>
In-Reply-To: <450680@nixpkgs.nixlore.dev>
References: <450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450680#issuecomment-3392404641
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp that output is from main without the patch. It seems to work with my patch as the env var was passed down to mbedtls2. 

@leona-ya thanks for pointing that out, it wasn’t obvious to me. 

I’ll just note that in the embedded world upgrading is even more fraught as just a few extra cycles of cpu or bytes of ram/flash can cause issues. Once I’m back at my computer I’ll see about fixing the mbed package and review if picotool has plans to update.
