From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] immich: 2.6.3 -> 2.7.2
Date: Wed, 08 Apr 2026 19:54:11 +0000
Message-ID: <508048.c4209189227@nixpkgs.nixlore.dev>
In-Reply-To: <508048@nixpkgs.nixlore.dev>
References: <508048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508048#issuecomment-4209189227
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a security flaw and should be backported in my opinion.
XSS in immich: https://github.com/immich-app/immich/security/advisories/GHSA-9qx4-67jm-cc66
