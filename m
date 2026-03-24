From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging-next] chromium: fails to launch due to out of range read (SIGILL)
Date: Tue, 24 Mar 2026 12:54:19 +0000
Message-ID: <499982.c4118024452@nixpkgs.nixlore.dev>
In-Reply-To: <499982@nixpkgs.nixlore.dev>
References: <499982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499982#issuecomment-4118024452
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange has this been raised upstream? I would appreciate if this could be eventually fixed on chromium's side. It looks like this one was an unintentional violation, and the codebase looks like it at least _intends_ to be `-fstrict-flex-array=1` clean, so I think there's a good chance that upstream is willing to fix this and possibly even eventually enforce it.

Both me and @networkException had no time for this yet, so no, not yet, unfortunately.
