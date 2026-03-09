From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rWrapper: makeWrapper too slow for many packages
Date: Mon, 09 Mar 2026 10:31:15 +0000
Message-ID: <497990.c4022753909@nixpkgs.nixlore.dev>
In-Reply-To: <497990@nixpkgs.nixlore.dev>
References: <497990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497990#issuecomment-4022753909
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do maintain R, it is the default because `rWrapper` predates `makeBinaryWrapper` and we simply haven't encountered this issue up until now. I think this is understandable, particularly as it seems to affect macos more, which is not a platform I at least typically use.
