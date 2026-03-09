From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/radicle: cannot interact with running radicle-node service
Date: Mon, 09 Mar 2026 20:31:49 +0000
Message-ID: <498293.c4026720550@nixpkgs.nixlore.dev>
In-Reply-To: <498293@nixpkgs.nixlore.dev>
References: <498293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498293#issuecomment-4026720550
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ju1m!

If you are reviewing the documentation, you might want to update the link in `services.radicle.settings` (it's dead).

I'd also suggest considering these instead of the source link (they are IMHO easier to read and probably need less maintenance since there's the version tag):

https://docs.rs/radicle/0.21.0/radicle/profile/config/struct.Config.html
https://docs.rs/radicle/0.21.0/radicle/web/struct.Config.html
https://docs.rs/radicle/0.21.0/radicle/cli/struct.Config.html
https://docs.rs/radicle/0.21.0/radicle/node/config/struct.Config.html
