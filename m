From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-money: init at 3.6.0
Date: Mon, 23 Mar 2026 05:18:24 +0000
Message-ID: <501852.c4108076746@nixpkgs.nixlore.dev>
In-Reply-To: <501852@nixpkgs.nixlore.dev>
References: <501852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501852#issuecomment-4108076746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you should add optional-dependencies to nativeCheckInputs using lib.concatAttrValues.
