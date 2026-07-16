From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Thu, 16 Jul 2026 05:34:50 +0000
Message-ID: <541855.c4988559214@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-4988559214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And which tests fail for you? The same as on Hydra, i.e.,

* `test_01_unpwd_empty_password_set`
* `test_03_publish_helper_qos0`
* `test_03_publish_helper_qos0_v5`
* `TestPublish.test_publish_before_connect[unix]`

?
