From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: language packs don't enable on 149
Date: Sun, 12 Apr 2026 16:00:28 +0000
Message-ID: <509190.c4231870715@nixpkgs.nixlore.dev>
In-Reply-To: <509190@nixpkgs.nixlore.dev>
References: <509190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509190#issuecomment-4231870715
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the wrapper can be adjusted to patch individual locales (selected by a wrapper option).

Now that i'm thinking of it, it'd be useful to have that logic for vanilla Firefox as well, instead of making the browser fetch the locale, like NixOS module does it
