From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wayland/wayland-session: enable wlrobs
Date: Sun, 17 Aug 2025 06:41:50 +0000
Message-ID: <434391.c3194172943@nixpkgs.nixlore.dev>
In-Reply-To: <434391@nixpkgs.nixlore.dev>
References: <434391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434391#issuecomment-3194172943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've never needed to use this plugin to get OBS working on Wayland, PipeWire was enough. What does it do to improve Wayland screen capture?

I've never got screen capture working on Wayland without enabling `wlrobs`.  Maybe it's because the module of the compositor you are using already handles it?

Edit: I think it's a `wlroots` based compositor issue.  I'm thinking of a way to make this only apply to `wlroots` based compositors.
