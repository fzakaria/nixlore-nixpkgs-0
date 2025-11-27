From: "conatsera" <conatsera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36
Date: Thu, 27 Nov 2025 13:22:57 +0000
Message-ID: <456509.c3585842604@nixpkgs.nixlore.dev>
In-Reply-To: <456509@nixpkgs.nixlore.dev>
References: <456509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456509#issuecomment-3585842604
X-GitHub-Login: conatsera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this seems unmaintained we should also consider dropping it imo... it still seems used in a few places but it's not obvious to me that it's essential.

That's true and other distros have long ago moved to deprecate it already: https://bugzilla.redhat.com/show_bug.cgi?id=1495181 . I only noticed this package because it's a dependency of nfs-utils which is being pulled in by zfs support in the minimal installer ISO, which ends up blocking building that from source. This patch would be a short-term way to get that building for the upcoming 25.11 release without having to make and review changes to the 8 packages currently depending on tcp_wrappers
