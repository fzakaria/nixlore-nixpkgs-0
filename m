From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Wed, 19 Aug 2026 07:54:15 +0000
Message-ID: <553735.c5339165777@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5339165777
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I agree with @roberth. I wouldn't add more abstractions in this case. Just use plain
mkOption. Good abstractions should be deep.
