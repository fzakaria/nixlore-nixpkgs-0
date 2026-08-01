From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 13:58:39 +0000
Message-ID: <547493.c5151741137@nixpkgs.nixlore.dev>
In-Reply-To: <547493@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#issuecomment-5151741137
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing `nix run 'nixpkgs#nixpkgs-review' -- pr 547493`, which previously worked, just tried to build jujutsu and failed on a localisation error (my machine is not in English):
```
"Cloning ..."
"<Localized version of "Cloning">
```
Running it again, but I am king of hoping it "just" works on your sides as expected.
