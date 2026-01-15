From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.syntax-highlighting
Date: Thu, 15 Jan 2026 09:23:44 +0000
Message-ID: <480302.c3753730183@nixpkgs.nixlore.dev>
In-Reply-To: <480302@nixpkgs.nixlore.dev>
References: <480302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480302#issuecomment-3753730183
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `build/data/generated/compressed-syntax` the `xml` files have timestamps in the language versions which seems suspect: `<language version="1768468449" kateversion="5.62" name="Jinja/Alerts" section="Other" extensions=""`
