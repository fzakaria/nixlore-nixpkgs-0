From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 10:11:23 +0000
Message-ID: <537480.c4875121317@nixpkgs.nixlore.dev>
In-Reply-To: <537480@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#issuecomment-4875121317
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand, but the problem you're actually fighting with is not a lack of prose but a lack of agreed-on workflows that solve agreed-on problems (of which there notably is no lack). And from that perspective, this change is correct. It's just that you'll then run into one of the following:
- Complaints that the unpinned reference produces confusion when things start shifting around
- People ignoring the guide and using flakes, continuing to complain that they're not stable for dumb reasons and that documentation sucks and upstream doesn't know what users want

...all of which we've had already 2-3 years ago with the same sort of efforts. It's only part of the problem where the document lives. The larger part is whether there exists robust (and somewhat convenient) patterns or automation for doing the thing you want to do as a user. Unpinned references are known not to be robust...

But yeah, I'll shut up about that now. The change is not making things worse, and the plan to move things that belong together into a single source of truth is correct.
