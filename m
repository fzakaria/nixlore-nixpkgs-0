From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud30: Forms page is blank
Date: Sat, 30 Aug 2025 11:43:56 +0000
Message-ID: <435644.c3239209934@nixpkgs.nixlore.dev>
In-Reply-To: <435644@nixpkgs.nixlore.dev>
References: <435644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435644#issuecomment-3239209934
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK yeah, this is not a bug in the module.

The app's download link on the market-place references https://github.com/nextcloud-releases/forms/releases/download/v5.1.2/forms-v5.1.2.tar.gz. You're downloading the zip from nextcloud/forms that's missing a few artifacts such as the forms-style.css.

I guess the easiest option is to use `forms` from the app package-set we provide.
