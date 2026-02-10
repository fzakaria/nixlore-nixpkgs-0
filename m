From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Tue, 10 Feb 2026 18:25:54 +0000
Message-ID: <488867.c3879953820@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3879953820
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should also never happen. Why would a second module also add systemPackages, if we're relying on merging?
