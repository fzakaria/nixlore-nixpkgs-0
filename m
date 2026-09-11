From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 11 Sep 2026 13:15:24 +0000
Message-ID: <507455.c5634970339@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5634970339
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO for this to be merged we need to confirm your changes are applied to (and work) for both GTK 3 and GTK 4 and confirms to work with GNOME and GTK3-based desktops. From your reply I haven't fully grasped if this breaks GTK 4 apps or not?

Ideally we should also not have multiple mechanisms doing the same thing, if you think some code in the GNOME module is now redundant, we should (try to) remove it and test.
