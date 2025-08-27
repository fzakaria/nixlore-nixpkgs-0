From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Wed, 27 Aug 2025 08:40:35 +0000
Message-ID: <437195.c3227314269@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3227314269
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay. Search and hydra will go through every attrset which has recurseIntoAttr. So this actually looks like it makes sense. Just makes me wonder why it hadn’t been done like that before.
