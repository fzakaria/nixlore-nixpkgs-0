From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: ship upstream tmpfiles.d configuration
Date: Mon, 27 Apr 2026 02:01:56 +0000
Message-ID: <513741.c4323709724@nixpkgs.nixlore.dev>
In-Reply-To: <513741@nixpkgs.nixlore.dev>
References: <513741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513741#issuecomment-4323709724
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK by me. I'm always a bit scared of upstream `tmpfiles` because some people don't understand that they are really quite temporary and systemd can clean them up, so they sometimes use the tempfiles to create things that aren't temporary and then they get surprise-deleted later.
