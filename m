From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome{38,40,41,42,43,44,45,46,47}Extensions: drop
Date: Sun, 04 Oct 2026 13:15:22 +0000
Message-ID: <567532.c5980345770@nixpkgs.nixlore.dev>
In-Reply-To: <567532@nixpkgs.nixlore.dev>
References: <567532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567532#issuecomment-5980345770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, we are removing these to make Nixpkgs smaller, both in checkout size (&minus;6 MB) and in the number of attributes to evaluate (&minus;7696 checks to run).

IIRC, we initially packaged last two versions because @﻿piegamesde, who implemented it, used Arch at the time, and we tended to update to a newer versions of GNOME faster those days. Later, when GNOME disabled the version check, we extended it to more versions. But now that the check is enabled again, it is not worth it to support older versions again.
