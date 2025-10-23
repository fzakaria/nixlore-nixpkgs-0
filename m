From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alacritty{-graphics}: 0.15.1 -> 0.16.0
Date: Thu, 23 Oct 2025 21:09:32 +0000
Message-ID: <453142.c3439203130@nixpkgs.nixlore.dev>
In-Reply-To: <453142@nixpkgs.nixlore.dev>
References: <453142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453142#issuecomment-3439203130
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddogfoodd if you're motivated for it, you could rework this PR to split out the src derivations for the two packages, and then already bump alacritty to the new version, while keeping the fork still on the old one.
If not, then I'll try to do so in the next days and push to this branch if you don't mind.
