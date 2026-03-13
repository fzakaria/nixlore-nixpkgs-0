From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Fri, 13 Mar 2026 19:53:27 +0000
Message-ID: <499456.c4057606310@nixpkgs.nixlore.dev>
In-Reply-To: <499456@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#issuecomment-4057606310
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrating to `finalAttrs` is breaking on other packages that import and override this. I need to update those packages as well.
