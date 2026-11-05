From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-rs: 0.3.1 -> 0.3.2
Date: Thu, 05 Nov 2026 10:08:44 +0000
Message-ID: <578782.c6655272045@nixpkgs.nixlore.dev>
In-Reply-To: <578782@nixpkgs.nixlore.dev>
References: <578782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578782#issuecomment-6655272045
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, ~~would you have time to review this? I asked Sigmanificient before (see a comment above), but he did not respond, so I assume he did not have time.~~
__Edit__: Thanks, that was quick!

This PR is now a plain version bump to the new upstream release, so it hopefully should not be controversial. It would be great to get this and #577948 merged soon so that TUXEDO users running nixos-unstable can update without requiring an overlay as a workaround.

Once this is merged, I plan to label it for a backport to 26.05 as well, so that the tuxedo-drivers update can be backported too (`linuxPackages_latest` also fails to build on 26.05).
