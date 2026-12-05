From: "Cybolic" <Cybolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emborg
Date: Sat, 05 Dec 2026 12:36:08 +0000
Message-ID: <563026.c7438072674@nixpkgs.nixlore.dev>
In-Reply-To: <563026@nixpkgs.nixlore.dev>
References: <563026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563026#issuecomment-7438072674
X-GitHub-Login: Cybolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not immediately obvious from the error, but this has been reported on the emborg issue tracker: https://github.com/KenKundert/emborg/issues/87

There's a patch to remove the broken tests linked in that report.

EDIT: To clarify, this is an in issue with emborg's tests and their use of symlinks, which is no longer compatible with borg after version 1.4.5 fixed CVE-2026-62268.
