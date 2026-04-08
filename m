From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: silently fails to `--upgrade` on systems without channels
Date: Wed, 08 Apr 2026 23:16:21 +0000
Message-ID: <508102.c4210315659@nixpkgs.nixlore.dev>
In-Reply-To: <508102@nixpkgs.nixlore.dev>
References: <508102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508102#issuecomment-4210315659
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair enough; although I would say silently failing is a bug, albeit a minor one in this case.

Bug for me is more "this is breaking someone workflow" or "this broke something that people used to rely". This is a new validation, so more of a feature request in my opinion.

If silent failing is a bug, we can just agree that nixos-rebuild (the legacy one) by itself was a bug. It was a miracle it worked at all. Sadly thanks to this, nixos-rebuild-ng can't fix all the issues because people started relying in those "bugs".

> I understand, I'll look into implementing this when I have some time.
> Should I not have mentioned you?

Not at all, please ping me. I actually prefer to get pinged to all nixos-rebuild-ng issues instead of being blindly of some discussions that are happening (and this happened in the past), just for people to open a PR later and I need to say "this doesn't work" because I wasn't included in the original discussion.
