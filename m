From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 20:47:36 +0000
Message-ID: <513348.c4330343841@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4330343841
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I very much agree that everything in one manpage is helpful for searching, that's why zshall exists. Once people know which section covers whatever they are interested in there is a more focussed and possibly faster processed manpage available to them, e.g. zshoptions.

My intent in mentioning the possiblity of a split configuration.nix was merely to offer an alternative path, that exists today for other "large" manpages that are smaller than configuration.nix by a factor of about 12 (zshall ~30k lines, configuration.nix ~378k lines).

What kind of flag to you have in mind to address this?
