From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_speedtest-tracker_1.14.6_=E2=86=92_1.15.1?=
Date: Wed, 04 Nov 2026 10:29:08 +0000
Message-ID: <583104.c6628445142@nixpkgs.nixlore.dev>
In-Reply-To: <583104@nixpkgs.nixlore.dev>
References: <583104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583104#issuecomment-6628445142
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try https://github.com/Mic92/nix-update, but you might need to do it by hand: set all hashes (`hash`, `vendorHash`) to the empty string, change the `version` attribute to the version you want to upgrade to, build the package, get the hash from the error message, fill it in. Then run the tests and ensure it works for you locally.
You can also look at how previous updates looked like: https://github.com/NixOS/nixpkgs/pull/546351
