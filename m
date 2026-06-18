From: "vanrein" <vanrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kip: init at 0.15.0
Date: Thu, 18 Jun 2026 08:36:34 +0000
Message-ID: <530983.c4739740661@nixpkgs.nixlore.dev>
In-Reply-To: <530983@nixpkgs.nixlore.dev>
References: <530983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530983#issuecomment-4739740661
X-GitHub-Login: vanrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thought: You need to create an account on the `kipd` node, and authenticate during `kip down` but not during `kip up`.  Could that be what is blocking you?
https://gitlab.com/arpa2/kip/-/blob/master/test/CMakeLists.txt#L218-221
https://gitlab.com/arpa2/kip/-/blob/master/test/CMakeLists.txt#L197-199
https://gitlab.com/arpa2/kip/-/blob/master/test/CMakeLists.txt#L212-214
