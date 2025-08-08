From: "stephenstubbs" <stephenstubbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supabase-cli: 2.23.7 -> 2.33.9
Date: Fri, 08 Aug 2025 02:45:41 +0000
Message-ID: <431891.c3166392733@nixpkgs.nixlore.dev>
In-Reply-To: <431891@nixpkgs.nixlore.dev>
References: <431891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431891#issuecomment-3166392733
X-GitHub-Login: stephenstubbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kashw2 it seems to work for me when I install from this branch to test which is why I didn't change them to lib.fakeHash to see what I need to update them to. I vaguely remember it warning me that the hashes were incorrect when I updated a package before and then I updated them but it doesn't seem to be the case with this one.

I updated them by using lib.fakeHash but just curious if you know how it installed for me without updating them.
