From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Fri, 29 Aug 2025 12:53:54 +0000
Message-ID: <438210.c3236947367@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#issuecomment-3236947367
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dguibert as the comment at the top of the file indicates, we try not to make any new static uid/gid assignments unless really necessary.

Can this service run with `DynamicUser = true` instead?
