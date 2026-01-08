From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Thu, 08 Jan 2026 21:13:10 +0000
Message-ID: <435964.c3725827228@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3725827228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/477666 it stands to reason that the Savannah admins have disabled cgit snapshotting.

Guix[^1] for example, shows the "Download' section in the tags header but clicking on it leads you to the revision status rather than a download link. Grub[^2] is the same way, Emacs[^3] too.

[^1]: https://cgit.git.savannah.gnu.org/cgit/guix.git/
[^2]: https://cgit.git.savannah.gnu.org/cgit/grub.git/
[^3]: https://cgit.git.savannah.gnu.org/cgit/emacs.git/

Re-opening this PR, glad I didn't delete the patches. But now the question is that a nixpkgs fetcher is in a non-working state, so this deprecation will have to be backported to 25.11 from the looks of it. This makes me think instead of outright removal, a deprecation is more warranted in the off-chance that the Savannah administrators decide to re-enable the feature or that there exists a savannah package that still has snapshots or snapshots are re-enabled for some packages but not all.  

I can't find an official announcement of this change, finding a response from the Savannah admins would be helpful. 

CC: @jian-lin  @philiptaron
