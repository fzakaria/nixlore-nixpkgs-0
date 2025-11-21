From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Fri, 21 Nov 2025 05:30:53 +0000
Message-ID: <463615.c3561460134@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3561460134
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CJK works on `142.0.7444.134` for me

Probably some kind of font configuration issue? I can see that happening because chrome can't find CJK font. You should check and share your font configuration `chrome://settings/fonts`

And maybe try launching chrome with clean config `google-chrome-stable --user-data-dir=$(mktemp -d)`
