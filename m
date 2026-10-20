From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Tue, 20 Oct 2026 23:23:08 +0000
Message-ID: <573565.c6304034207@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565#issuecomment-6304034207
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we start setting soname, then let's set the suffix to `.$version` instead of `.0`?

> libsqlite3.so without version, and that isn't available on Debian without installing the dev packages for sqlite3.

Does Debian also set up a link with the real version number?
