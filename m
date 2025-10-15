From: "bpavuk" <bpavuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Wed, 15 Oct 2025 20:08:51 +0000
Message-ID: <452229.c3408074066@nixpkgs.nixlore.dev>
In-Reply-To: <452229@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#issuecomment-3408074066
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it a bit more, and I spotted a caveat - you cannot use `kobweb run` command outside an environment like IntelliJ IDEA's terminal - `kotlinNpmInstall` task complains about inability to use its own distribution of Node. possibly, nix-ifying a Kotlin/JS project and building a FHS environment around it can help, but it still requires some amount of per-project hassle and I didn't try that, so I don't know *for sure*.

it is still incredibly useful! seamless experience while in IDEA and access to project generator are worth inclusion in Nixpkgs in my opinion. 8/10!
