From: "linusfri" <linusfri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eden: fix glib gio error
Date: Sun, 19 Jul 2026 13:48:56 +0000
Message-ID: <541893.c5015961474@nixpkgs.nixlore.dev>
In-Reply-To: <541893@nixpkgs.nixlore.dev>
References: <541893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541893#issuecomment-5015961474
X-GitHub-Login: linusfri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure if this is needed, eden is a qt app and I don't have any problems with using file dialogs on my system, though I don't use gnome.

That's really strange. I cannot use eden at all until i apply the fix in this PR. Is gnome maybe not correctly configured on my end? Although that also seems strange..

Also, if i were to "fix" gnome on my end if there even is a problem with it, this does not feel like the right way to go. The package should not depend on something on my machine in that way, right?

There has to be other people using GNOME that has the same problem?
