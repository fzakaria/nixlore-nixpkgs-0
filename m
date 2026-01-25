From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sun, 25 Jan 2026 18:56:14 +0000
Message-ID: <483493.c3797086900@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#issuecomment-3797086900
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a goal for this to support fonts that do actually require a buildPhase? I'd like to see one migrated to this to see how egronomic it is.

It should now! I've only done any logic for fixupPhase at this point because I found the others don't have a noticeable speed impact. I can migrate one now.
