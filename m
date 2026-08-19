From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokemmo-installer: broken / outdated
Date: Wed, 19 Aug 2026 17:06:02 +0000
Message-ID: <554057.c5345448328@nixpkgs.nixlore.dev>
In-Reply-To: <554057@nixpkgs.nixlore.dev>
References: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057#issuecomment-5345448328
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh one thing to note, if we do want to switch to using `pokemmo-launcher` directly, we should ensure that the wrapper creates & runs inside of `${XDG_DATA_HOME:-$HOME/.local/share}/pokemmo` for backwards compatibility with the `pokemmo-installer`.

Or potentially also auto-migrate to using the new XDG state dir standard: `${XDG_STATE_HOME:-$HOME/.local/state}/pokemmo`

https://specifications.freedesktop.org/basedir/latest
