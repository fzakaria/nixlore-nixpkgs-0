From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: remove directories with generated content
Date: Tue, 27 Oct 2026 06:03:09 +0000
Message-ID: <579383.c6435007391@nixpkgs.nixlore.dev>
In-Reply-To: <579383@nixpkgs.nixlore.dev>
References: <579383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579383#issuecomment-6435007391
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing you'll symlink these somewhere in the module you write?

Yes… out to `/var/lib/flyspray`

> Off-topic but, why are you using flyspray?

They have first-class XMPP integrations & a simple setup. Many bug trackers are too tightly integrated into a code forge (which are 90% Git)—which I don’t use Git.
