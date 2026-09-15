From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: XDG mime type is not set up automatically
Date: Tue, 15 Sep 2026 22:53:35 +0000
Message-ID: <563726.c5689170065@nixpkgs.nixlore.dev>
In-Reply-To: <563726@nixpkgs.nixlore.dev>
References: <563726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563726#issuecomment-5689170065
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t have any plugins installed.

Zathura uses plugins for viewing file formats. Without a PDF plugin like MuPDF or Poppler, zathura cannot view PDFs. The `zathura` package already comes with the (official) mupdf, djvu, ps, and cb plugins by default, though this can be controlled by overriding the `useMupdf` and `plugins` arguments (or manually via the `zathuraPkgs` scope).

> Sorry, I meant before updating.

What did you update from/to? Both nixpkgs and home-manager (and any other changes you may have made).

Actually, it looks like you have your stuff on https://github.com/dastarruer/dotfiles. Which commit broke things?
