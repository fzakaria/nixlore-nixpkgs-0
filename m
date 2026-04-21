From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.28.3 -> 1.30.0
Date: Tue, 21 Apr 2026 14:20:40 +0000
Message-ID: <511564.c4289273184@nixpkgs.nixlore.dev>
In-Reply-To: <511564@nixpkgs.nixlore.dev>
References: <511564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511564#issuecomment-4289273184
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this version with `openssl_4_0` should enable the [ECH](https://blog.nginx.org/blog/encrypted-client-hello-comes-to-nginx) feature, AIUI.
