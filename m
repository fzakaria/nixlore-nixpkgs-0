From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 11 Sep 2026 20:48:33 +0000
Message-ID: <507455.c5640456076@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5640456076
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO for this to be merged we need to confirm your changes are applied to (and work) for both GTK 3 and GTK 4 and confirms to work with GNOME and GTK3-based desktops. From your reply I haven't fully grasped if this breaks GTK 4 apps or not?

GTK4 seems to have the same kind of issues but GTK3 problem seems to be a lot more common, which is why I initially overlooked it until you raised it up. But due to the fact that they use different schema keys, this PR doesn't affect GTK4 in any way and both could be "fixed" separately, rather than at the same time.
