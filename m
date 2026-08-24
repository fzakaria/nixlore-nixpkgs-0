From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 24 Aug 2026 11:10:28 +0000
Message-ID: <553430.c5394379222@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5394379222
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably also note somewhere that disabling `logindSupport` will basically completely mess up v4l2 device handling on seat changes, which is going to leave a bunch of laptop (and phone, though I'm guessing finix doesn't care about that) with broken webcams, so it's really not a thing you should be enabling lightly.
