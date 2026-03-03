From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy: remove redundant user creation
Date: Tue, 03 Mar 2026 07:01:18 +0000
Message-ID: <492803.c3989098688@nixpkgs.nixlore.dev>
In-Reply-To: <492803@nixpkgs.nixlore.dev>
References: <492803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492803#issuecomment-3989098688
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this warrants a changelog update, but you should use [`mkRemovedOptionModule`](https://noogle.dev/f/lib/mkRemovedOptionModule) with a message saying that static user support has been removed, instead of flat-out deleting the options (sorry for not being clear about this earlier).
