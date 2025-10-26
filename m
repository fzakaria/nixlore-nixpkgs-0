From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kmymoney
Date: Sun, 26 Oct 2025 18:37:48 +0000
Message-ID: <455948.c3448763451@nixpkgs.nixlore.dev>
In-Reply-To: <455948@nixpkgs.nixlore.dev>
References: <455948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455948#issuecomment-3448763451
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora already provides a patch for Qt 6.10: https://src.fedoraproject.org/rpms/kmymoney/blob/rawhide/f/kmymoney-fix-build-against-qt-6-10.patch. Applying the same patch should probably fix the issue.
