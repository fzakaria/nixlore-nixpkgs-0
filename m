From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Thu, 26 Mar 2026 13:54:43 +0000
Message-ID: <502924.c4135044288@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4135044288
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And before we get to Hydra working on this, I'd prefer if you didn't include `master..staging` stuff in the tested commit.  Otherwise we'll be debugging unrelated breakages in that jobset as well.

Doing so will delay it then, since it relies on a couple package bumps that are in current staging. I'm on mobile but off the top of my head: gettext 1.0, mesa-libgbm 26.0.3, something from GNU that @trofi put up in January. Maybe one more that's escaping me.
