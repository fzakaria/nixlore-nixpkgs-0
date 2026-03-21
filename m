From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-money: init at 3.6.0
Date: Sat, 21 Mar 2026 20:31:42 +0000
Message-ID: <501852.r3986756815@nixpkgs.nixlore.dev>
In-Reply-To: <501852@nixpkgs.nixlore.dev>
References: <501852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501852#pullrequestreview-3986756815
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add
```nix
optional-dependencies = {
  exchange = [ certifi ];
};
```
