From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/netbird/server: make 'stateDir' configurable
Date: Fri, 27 Feb 2026 09:58:23 +0000
Message-ID: <447461.c3971931400@nixpkgs.nixlore.dev>
In-Reply-To: <447461@nixpkgs.nixlore.dev>
References: <447461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447461#issuecomment-3971931400
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do agree that it is nice, but the consensus seems to be that systemd should manage the state directory, and that we generally have stopped exposing the `dataDir`/`stateDir`. Instead this can be handled with bindmounts/symlinks like impermanence, etc. does.
> 
> See discussion here when ersatztv was merged into nixpkgs - [#348655 (comment)](https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2314132354):)

@eyJhb thanks, I appreciate the review. Closing this and migrating our internal workflows away from `dataDir` / `stateDir` 🙏
