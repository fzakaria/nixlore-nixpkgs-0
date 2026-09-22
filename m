From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: sets `GDK_BACKEND=x11` by default
Date: Tue, 22 Sep 2026 06:28:45 +0000
Message-ID: <562979.c5772144772@nixpkgs.nixlore.dev>
In-Reply-To: <562979@nixpkgs.nixlore.dev>
References: <562979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562979#issuecomment-5772144772
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really think we should do this. 

Upstream assumes that xwayland is always available. Unless there's additional work that's been done it seems like this will just reintroduce the leak this was trying to solve. I'm not really seeing that in any other linked issues or commits.

If you can get away with it on your own system that's great but unless we can be sure that the issue is gone I don't think we should do this since people with less memory might hit this much more frequently otherwise.
