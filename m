From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.19.4 -> 2.20.0
Date: Thu, 13 Nov 2025 19:42:15 +0000
Message-ID: <458928.c3529430184@nixpkgs.nixlore.dev>
In-Reply-To: <458928@nixpkgs.nixlore.dev>
References: <458928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458928#issuecomment-3529430184
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upgrading ansible is sometimes associated with breakage and keeping one or two relativly new versions should be ok

I know this pain. But actually with Nix there is no problem with running ansible from an older nixpkgs commit.
And if it's really really needed for whatever specific reason there are the overrides that allow you to achieve whatever version you want, even one that is not in nixpkgs, not cached, or whatever.
