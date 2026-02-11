From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Wed, 11 Feb 2026 06:15:01 +0000
Message-ID: <488867.c3882476589@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3882476589
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then again, I don't believe any modules should use that option, since they can just add it to systemPackages (which is the standard for every shell).
