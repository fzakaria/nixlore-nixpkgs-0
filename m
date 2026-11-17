From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Tue, 17 Nov 2026 11:34:25 +0000
Message-ID: <589462.r5937672620@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#pullrequestreview-5937672620
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What i've used locally is https://gist.github.com/herbetom/d2ba175a5959c8172f13d91cd8f70618

But certainly no guarantee it's optimal.

I didn't yet look into this PR in depth but i generally would prefer to use a DynamicUser approach. Hardcoding Users, if that isn't required, always seems weird to me.
