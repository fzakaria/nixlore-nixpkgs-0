From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: fix segfault on startup with patchelf 0.19
Date: Sat, 07 Nov 2026 13:01:04 +0000
Message-ID: <584391.c6707269425@nixpkgs.nixlore.dev>
In-Reply-To: <584391@nixpkgs.nixlore.dev>
References: <584391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584391#issuecomment-6707269425
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this! I wanna be a bit careful before we get this merged because I recall at one point the patchelf update had been reverted/was going to be for the short term because of some issues.
> 
> I can't seem to find the note I'm thinking of, do you happen to know the status of that?

Maybe we could gate this by patchelf version?
