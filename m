From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird_3: 3.0.13 -> 3.0.14; firebird_4: 4.0.6 -> 4.0.7; firebird_5: init at 5.0.4
Date: Sun, 26 Apr 2026 09:02:00 +0000
Message-ID: <511515.c4321678958@nixpkgs.nixlore.dev>
In-Reply-To: <511515@nixpkgs.nixlore.dev>
References: <511515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511515#issuecomment-4321678958
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we fully backport this to `25.11` or should we keep it there on version `4.0` and ony backport the individual updates to version `3.0` and `4.0`? I can't find anything breaking / not backwards compatible in the changelog for `5.0`.

backporting new `firebird_5` is [permitted](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases). So let's just backport it fully.
