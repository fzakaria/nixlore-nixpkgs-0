From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Firefox Crashes when Opening Links in Element
Date: Sat, 04 Apr 2026 19:56:54 +0000
Message-ID: <498954.c4187658071@nixpkgs.nixlore.dev>
In-Reply-To: <498954@nixpkgs.nixlore.dev>
References: <498954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498954#issuecomment-4187658071
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to a mismatch in nss versions used. Firefox Rapid uses nss_latest and regular programs use nss (the LTS version).

The correct fix is likely what @Toboi mentiond. 

Migrating programss to `nss_latest` is not an acceptable fix.
