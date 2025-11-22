From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: inline patch files from dead sources
Date: Sat, 22 Nov 2025 00:00:37 +0000
Message-ID: <463819.c3565036658@nixpkgs.nixlore.dev>
In-Reply-To: <463819@nixpkgs.nixlore.dev>
References: <463819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463819#issuecomment-3565036658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of all the patches listed in unzip, these two stand out as depending on dubious or unreliable sources.

sources.debian.org is neither dubious nor unreliable in itself but they delete old source archives and so the download links break overtime.

> Concretely, the Internet Archive was down yesterday (Nov 20, 2025) and caused build failures for the unzip package. I also can't imagine that the IA folks want to be a hard dependency for this.

Debatable, we use them often for software with no stable download URLs. I think for the first patch it does not matter. The 2nd is a bit bigger, but should be still fine.

> That is simply not true?

Lets not get distracted with that off-topic discussion. Primarily relying on the cache for files is brittle and not great as that can break when switching fetchpatch or bootstrapping other architectures or so.
