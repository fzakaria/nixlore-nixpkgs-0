From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: inject gsettings schema paths into XDG_DATA_DIRS
Date: Tue, 28 Jul 2026 00:19:50 +0000
Message-ID: <546288.c5098332956@nixpkgs.nixlore.dev>
In-Reply-To: <546288@nixpkgs.nixlore.dev>
References: <546288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546288#issuecomment-5098332956
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking all Wayland Linux users of all Mozilla apps, so I won't wait for a review longer to merge it. Let me know if there's an issue with it (post-merge 😁) and we will deal with it. For Darwin, it's zero rebuilds so no impact at all. The only audience that could still be theoretically impacted are X11 users, but I also checked that it opens on my XQuartz (albeit w/o GL).
