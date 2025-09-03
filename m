From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Wed, 03 Sep 2025 20:09:14 +0000
Message-ID: <439811.c3250617108@nixpkgs.nixlore.dev>
In-Reply-To: <439811@nixpkgs.nixlore.dev>
References: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811#issuecomment-3250617108
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm not sure if nodejs plans to revert the breaking change. If they don't we probably need a backport of https://github.com/renovatebot/renovate/pull/37325 to Renovate 39. Or we backport a newer Renovate version, but that would include (small) breaking changes.
