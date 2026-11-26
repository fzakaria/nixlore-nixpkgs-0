From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc7zip: init at 1.10.0; butler: modernize, use `libc7zip`
Date: Thu, 26 Nov 2026 04:16:49 +0000
Message-ID: <593344.r6068477338@nixpkgs.nixlore.dev>
In-Reply-To: <593344@nixpkgs.nixlore.dev>
References: <593344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593344#pullrequestreview-6068477338
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall looks good, builds and runs fine. The substitutions are needed, upstream rarely merges outside code PRs, so upstreaming changes to make packaging easier doesn't look worthwhile. Tested on x86_64-linux, aarch64-linux and aarch64-darwin. Tests, updateScript and extraction (7z, zip, tar.xz and RAR) all work as expected. itch also starts and uses the new butler daemon.

Reviewed-by: iedame <iedame@users.noreply.github.com>
