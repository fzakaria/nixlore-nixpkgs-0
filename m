From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Mon, 13 Jul 2026 17:52:22 +0000
Message-ID: <493853.c4960962705@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-4960962705
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overrideAttrs` is bound to run into edgecases. 

Perhaps just a simple `warnNextRelease` function with different behavior on stable and unstable is the way to go? That way there is no need for a second PR
