From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman: 2026.01.19.00 -> 2026.07.27.00
Date: Wed, 12 Aug 2026 13:59:10 +0000
Message-ID: <547897.c5267821968@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897#issuecomment-5267821968
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for checking! i think for this we mainly need to verify that darwin does not completely fall apart if we take this update, since it's caused problems in the past (well, and maintainer review). though i suppose if it's already broken it can't get *more* broken.
