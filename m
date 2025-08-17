From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wayland/wayland-session: enable wlrobs
Date: Sun, 17 Aug 2025 20:59:34 +0000
Message-ID: <434391.c3194648154@nixpkgs.nixlore.dev>
In-Reply-To: <434391@nixpkgs.nixlore.dev>
References: <434391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434391#issuecomment-3194648154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I've never needed to use this plugin to get OBS working on Wayland, PipeWire was enough. What does it do to improve Wayland screen capture?
> > 
> > 
> > I've never got screen capture working on Wayland without enabling `wlrobs`.  Maybe it's because the module of the compositor you are using already handles it?
> > Edit: I think it's a `wlroots` based compositor issue.  I'm thinking of a way to make this only apply to `wlroots` based compositors.
> 
> Negative, I use Sway and it's always been enough to just use OBS standalone. To be clear I'm not necessarily against the PR, but I'm just a little confused since I've never seen this issue nor ever heard anyone needing to use a plugin to get OBS working on Wayland. Feels like maybe there's a unique circumstance on your setup?

Interesting, I think I have a pretty straight forward setup.  I even had this issue when I was using Sway on Fedora.  I guess we just have to wait for some more feedback from other reviewers?  [Here](https://gitlab.com/yiyuzhou/flake)'s my system flake btw.  Hostname is galago.
