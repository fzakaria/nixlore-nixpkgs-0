From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyside6: Add numpy support
Date: Mon, 09 Feb 2026 23:47:41 +0000
Message-ID: <488767.c3874490627@nixpkgs.nixlore.dev>
In-Reply-To: <488767@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767#issuecomment-3874490627
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I went with an option is that numpy is a heavyweight dependency that you will force on people who don't need it. On the other hand it's also ubiquitous. I choose to former as strong enough a reason to add the option. But for me personally I would prefer just unilaterally enabling numpy support.
