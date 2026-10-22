From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: make assembly independent of store hardlinks
Date: Thu, 22 Oct 2026 23:38:13 +0000
Message-ID: <572581.c6353728216@nixpkgs.nixlore.dev>
In-Reply-To: <572581@nixpkgs.nixlore.dev>
References: <572581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572581#issuecomment-6353728216
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've probably already checked that, but just in case: Would it help to pass `-hardlinks off` to xorriso instead?
