From: "lortane" <lortane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: add desktop entry, set license to unfree
Date: Fri, 15 Aug 2025 21:18:00 +0000
Message-ID: <433015.c3192789076@nixpkgs.nixlore.dev>
In-Reply-To: <433015@nixpkgs.nixlore.dev>
References: <433015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433015#issuecomment-3192789076
X-GitHub-Login: lortane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay, that makes sense. I didn't know that nixpkgs handled it like that. 

In regards to your previous comment, I think it's unnecessary to download the old .deb file to add another 17MB of download size, since the old copyright is outdated, and the desktop file can easily be added as I did. What I can do resize the icon to the different sizes in install phase, since the public icon is 500x500 it should work just fine. Let me know if you are okay with it and I'll make the changes. 

If you still want to go with the .deb file route, I can do that too.
