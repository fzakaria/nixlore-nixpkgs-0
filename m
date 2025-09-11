From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate kmymoney and alkima to by-name
Date: Thu, 11 Sep 2025 12:37:42 +0000
Message-ID: <439244.c3280425807@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244#issuecomment-3280425807
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, the commit message `kmymoney: migrate to by-name` seems a bit abused, as the second commit also has a lot of refactorings (`rec -> finalAttrs` for example). Could you provide a more precise commit message?

I see that feedback given a lot of times, but is this really needed? Revert chance for this type of commits is very low and migrate to by-name implies some possible refactorings and modernizations along the way. We may be too nitpicky here
