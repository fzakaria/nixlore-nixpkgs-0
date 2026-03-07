From: "pho3nixf1re" <pho3nixf1re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.localstack-ext
Date: Sat, 07 Mar 2026 17:41:16 +0000
Message-ID: <437533.c4017001272@nixpkgs.nixlore.dev>
In-Reply-To: <437533@nixpkgs.nixlore.dev>
References: <437533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437533#issuecomment-4017001272
X-GitHub-Login: pho3nixf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, my issue is with different dependencies. Seems we need to add them to the nix build list like in
https://github.com/NixOS/nixpkgs/pull/439380/changes#diff-ca5c353d49782ac0863d0a2e50ab7a49f66e0eff352f624d5d02b0df2b750eec
