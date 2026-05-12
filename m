From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 12 May 2026 11:01:45 +0000
Message-ID: <511880.c4429835554@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4429835554
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunagl Perhaps I should post this before we end up working on the same thing: https://codeberg.org/ungeskriptet/nix-config/src/branch/stalwart

The module is in `modules/stalwart.nix` and an example config is in `machines/ryuzu/stalwart.nix`

I happen to do it exactly as you explained :)

Regarding the admin role, do you have issues when logging in? I have noticed an issue with `stalwart-cli apply` where Stalwart takes the hash literally as a password: https://github.com/stalwartlabs/cli/issues/10
