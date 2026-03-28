From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.musl-*: Fix locale bugs
Date: Sat, 28 Mar 2026 03:27:39 +0000
Message-ID: <497199.c4146572049@nixpkgs.nixlore.dev>
In-Reply-To: <497199@nixpkgs.nixlore.dev>
References: <497199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497199#issuecomment-4146572049
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built a few `stdenv` & seems to be fine. in the meantime, musl 1.2.6 has been released and includes these patches. could you either:
1. leave a note near the `fetchurl`s for those patches indicating that they can be dropped when we update to musl 1.2.6?
2. or just take the update now & remove the `fetchurl`s, but i'd assume that's a bit more work.
