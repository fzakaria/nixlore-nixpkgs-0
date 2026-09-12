From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 12:19:31 +0000
Message-ID: <562447.c5645839986@nixpkgs.nixlore.dev>
In-Reply-To: <562447@nixpkgs.nixlore.dev>
References: <562447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562447#issuecomment-5645839986
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I posted for staging because the original was on staging. But it was mechanical choice. 

I don't know of security implications of this change. It's to fix lldb on macOS 27 that will release this Monday. 

I could move it to regular branch I guess, but not sure if there's rush. I'd rather just land it as-is assuming it's ready.
