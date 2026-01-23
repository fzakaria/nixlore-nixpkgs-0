From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add official icon
Date: Fri, 23 Jan 2026 13:26:33 +0000
Message-ID: <482912.c3790234562@nixpkgs.nixlore.dev>
In-Reply-To: <482912@nixpkgs.nixlore.dev>
References: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912#issuecomment-3790234562
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the improved icon but I think requiring people who already have this installed to manually intervene when upgrading would be annoying.

Make it an `override`-able option of the package (`withIcon ? false`).
