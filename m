From: "mudmaster556" <mudmaster556@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Thu, 24 Sep 2026 15:24:35 +0000
Message-ID: <506404.c5817030908@nixpkgs.nixlore.dev>
In-Reply-To: <506404@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#issuecomment-5817030908
X-GitHub-Login: mudmaster556
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by adding `cacert` to `nativeCheckInputs`, which provides the CA bundle required by `reqwest/rustls` during tests.

Could you please rerun the `x86_64-linux` build?
