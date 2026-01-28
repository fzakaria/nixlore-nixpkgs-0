From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale.gui: init at 1.94.1; move from tailscale-gui
Date: Wed, 28 Jan 2026 21:34:24 +0000
Message-ID: <484852.c3814048838@nixpkgs.nixlore.dev>
In-Reply-To: <484852@nixpkgs.nixlore.dev>
References: <484852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484852#issuecomment-3814048838
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR. I agree these need to be kept in sync.
> 
> You can keep them synced with `inherit (tailscale) version;`. If you include the version in the `name` of the fetchurl, it'll also invalidate there too. There's no need to move the attrset for this rationale.
> 
> You do need now to write an updater script that also updates this. I think `claude-code` is a good example.

I'll open a new PR that does this soon
