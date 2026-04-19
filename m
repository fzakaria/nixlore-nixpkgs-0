From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-panel-with-applets: use structuredAttrs instead of passAsFile
Date: Sun, 19 Apr 2026 09:37:14 +0000
Message-ID: <502698.c4275617509@nixpkgs.nixlore.dev>
In-Reply-To: <502698@nixpkgs.nixlore.dev>
References: <502698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502698#issuecomment-4275617509
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the alternate fix - I did some digging last night and found one more issue related to this package in particular (will make a PR) and the other one was related to your fix. Could you take a look at https://github.com/NixOS/nixpkgs/pull/511330 ?

Ironically, neither problem was related to `passAsFile`.
