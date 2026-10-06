From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Tue, 06 Oct 2026 07:05:54 +0000
Message-ID: <570322.c6011207407@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6011207407
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, if you want to remove an unused dependency, please aim to understand why it was present in the first place.

Perhaps we should also avoid doing treewide Lua drops/bumps. #570393 has some drops where it's obvious why the dependency appears unused (e.g. because it's gated behind `luaBindings ? false`).
Those things are easier to miss in a treewide PR.
