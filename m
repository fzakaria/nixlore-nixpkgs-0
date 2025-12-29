From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Mon, 29 Dec 2025 11:52:39 +0000
Message-ID: <428206.c3696324374@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3696324374
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @timon-schelling Could you elaborate on:
> > Might be a good idea to make X11 optional because we only support it as 'best effort' upstream.
> 
> Are you saying that even if this version works, the next might not?
> What do you mean by making X11 optional?
> How would that help?

Major desktop environments are gradually phasing out X11 support, so upstream treats X11 as best-effort. X11 issues are not release blockers and may receive fewer resources than Wayland issues, though X11 is still supported for now.

I thought adding the option (package arg) for users to built without X11 support might be desirable, but I forgot that only one version would be in the nixpkgs cache and building Graphite takes a lot of time and resource.

I will add the missing X11 libs ASAP.
