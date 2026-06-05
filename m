From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Fri, 05 Jun 2026 20:29:30 +0000
Message-ID: <528513.r4439455648@nixpkgs.nixlore.dev>
In-Reply-To: <528513@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#pullrequestreview-4439455648
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

note: Technically, this is an optional dependency. But I don't see any harm in adding it.
~edit: Looking at the Lua source, it's optional as long as you don't have gpg signing enabled in your git config.~

@enderger could you please test this? :pray:

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
