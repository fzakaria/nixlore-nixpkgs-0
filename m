From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Sat, 13 Dec 2025 16:57:19 +0000
Message-ID: <464685.r3574470028@nixpkgs.nixlore.dev>
In-Reply-To: <464685@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#pullrequestreview-3574470028
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm pretty sure that message occurs only when "lustrating" is specifically requested by the user, so I feel like making it configurable would only be clutter. Feel free to disagree and I'll give this an approval anyways, but I don't think it's worth including.
> 
> I think there's no harm in adding it. It would be strange to only have _some_ messages in the scripts configurable.

I think it's actually kind of strange to have that specific message configurable, since I can't really imagine a reason someone would want to override it (unlike e.g. adding a custom message/logo/whatever to the stage 1 greeting). As I said though, this is non-blocking.

Apart from that I think this LGTM now, though the commits should still be squashed and renamed to follow the [conventions](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions).
