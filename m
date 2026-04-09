From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Thu, 09 Apr 2026 17:51:33 +0000
Message-ID: <493438.c4216322889@nixpkgs.nixlore.dev>
In-Reply-To: <493438@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#issuecomment-4216322889
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It likely won't be an issue since I suppose the package will be updated with a fixed version in this PR before being merged, but just in case:

See:

 - https://gitlab.freedesktop.org/libinput/libinput/-/work_items/1271
 - https://gitlab.freedesktop.org/libinput/libinput/-/work_items/1272
 - https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/1459
   - https://nvd.nist.gov/vuln/detail/CVE-2026-35093
   - https://nvd.nist.gov/vuln/detail/CVE-2026-35094
 - https://gitlab.freedesktop.org/libinput/libinput/-/commit/1920686963fe224f7d2f4fe195cbed651e11d455

Tagged as `1.31.1`.
