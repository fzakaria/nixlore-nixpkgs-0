From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Mon, 06 Jul 2026 08:15:22 +0000
Message-ID: <537028.r4634018516@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#pullrequestreview-4634018516
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the PR looks good to me, tho I have a feeling there may be a better way to handle the Meson->OpenSSL circular dependency. mlibc is also dependent on Meson and I didn't need to do this hack there (#371092). Will attempt to simplify that and respond.
