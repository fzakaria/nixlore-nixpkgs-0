From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komodo: temporary patch fix for build after rustc 1.9.2
Date: Fri, 13 Mar 2026 18:11:05 +0000
Message-ID: <499634.c4057066043@nixpkgs.nixlore.dev>
In-Reply-To: <499634@nixpkgs.nixlore.dev>
References: <499634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499634#issuecomment-4057066043
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am mostly just trying to get familiar with making changes and this seemed straightforward enough.

I tried to get things running with rustc 1.9.1 but couldn't figure it out, and thinking more about how nixpkgs works, it seems like that was not the right approach. I'm also not sure if this is the kind of breakage that merits a patch like this, or it would make more sense to have it be broken until it is fixed upstream.
