From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Fri, 08 May 2026 21:35:54 +0000
Message-ID: <507424.c4410046016@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4410046016
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this was updated? `rc` is a release candidate.

I believe that is appropriate, as addressed such critical bugs as copy to clipboard failure on GNOME and issues are often stemming from portal configs (or in case of X11 WM users, lack of Screenshot-supporting portals).

> There should at least be an release note to notify the breaking change

Yes, I agree. That is my huge oversight. I'll open PR tomorrow to add both a release note and a warning during build for good measure.
