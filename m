From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Tue, 02 Sep 2025 23:45:50 +0000
Message-ID: <435148.r3178501603@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#pullrequestreview-3178501603
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new commit "emacs-macport: fix build" looks good.

> I don’t love how this is separated from the actual declaration of
the source

`srcRepo` is separated to let downstream users be able to change it.
