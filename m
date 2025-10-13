From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject2: all FODs broken
Date: Mon, 13 Oct 2025 15:18:54 +0000
Message-ID: <451395.c3397959786@nixpkgs.nixlore.dev>
In-Reply-To: <451395@nixpkgs.nixlore.dev>
References: <451395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451395#issuecomment-3397959786
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see 2 options from here:

For short-term resolution, I agree.

I disagree about this being a viable option going forward. This means we'd have to invest time (that I don't have) into tooling to detect this and to update all FODs (and ideally make sure that no other changes are being slipped in). I don't see this happening currently.

> V1 works completely differently, depending on a custom Composer plugin for generating the vendor. IMO, this implementation is more fragile than V2.

Did it have hash mismatches after a while or something?
I'm asking because I'd like to understand what to expect here and having to develop tooling to deal with fod mismatch fallout means that the bar is rather low for me.
