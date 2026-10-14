From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 12:08:04 +0000
Message-ID: <573943.c6167972366@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#issuecomment-6167972366
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the difference is that you're making D-Bus session services in the NixOS config also be found via `XDG_DATA_DIRS`. What benefits does this have? The reason I can think of is to keep consistency with home-manager?
