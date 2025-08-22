From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Fri, 22 Aug 2025 07:15:35 +0000
Message-ID: <435407.r3143310743@nixpkgs.nixlore.dev>
In-Reply-To: <435407@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#pullrequestreview-3143310743
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With the renames, backwards-compatibility should be okay.
However, there is a couple issues here, most importantly the subtle difference between ini writer and `attrsToSection`.

That said: You started with a simple option addition, then went to rfc-42-ize this. rfc42 is the way, and i commend your dedication.
