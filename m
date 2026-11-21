From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.BerkeleyDB: db4 pin (26.05) breaks existing db-5.3 data on Linux, e.g. postgrey fails to start
Date: Sat, 21 Nov 2026 22:19:03 +0000
Message-ID: <577940.c7070095697@nixpkgs.nixlore.dev>
In-Reply-To: <577940@nixpkgs.nixlore.dev>
References: <577940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577940#issuecomment-7070095697
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this PR I created would help alleviate this kind of state management issue, assuming you're using a ZFS filesystem, by automatically taking a snapshot before activation https://github.com/NixOS/nixpkgs/pull/535406 Which makes rollback possible.
