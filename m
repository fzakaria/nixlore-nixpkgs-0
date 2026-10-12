From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iocaine: fix address family restrictions
Date: Mon, 12 Oct 2026 06:57:45 +0000
Message-ID: <571630.c6119336286@nixpkgs.nixlore.dev>
In-Reply-To: <571630@nixpkgs.nixlore.dev>
References: <571630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571630#issuecomment-6119336286
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, added a fix for that. Also realized that `AF_INET` and `AF_INET6` should be given when either settings are `null` (which is the default and also one of the cases for the nixos test) or any server has a non-uds bind.
