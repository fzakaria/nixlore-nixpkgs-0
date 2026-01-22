From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: use availability check for systemd
Date: Thu, 22 Jan 2026 14:12:04 +0000
Message-ID: <426101.c3784620390@nixpkgs.nixlore.dev>
In-Reply-To: <426101@nixpkgs.nixlore.dev>
References: <426101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426101#issuecomment-3784620390
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think you're right.  A lot of stuff checks `HAVE_SYSTEMD`, but that's always true if systemdunitdir is set.
