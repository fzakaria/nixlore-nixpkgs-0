From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo
Date: Mon, 10 Aug 2026 08:29:27 +0000
Message-ID: <536508.c5237764921@nixpkgs.nixlore.dev>
In-Reply-To: <536508@nixpkgs.nixlore.dev>
References: <536508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536508#issuecomment-5237764921
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkexec must be setuid root

`pkexec` setuid wrapper needs [opt-in](https://github.com/NixOS/nixpkgs/commit/e88efa73069adf9abd9b0e78d10a1367560728d2) using `security.polkit.enablePkexecWrapper` on nixos unstable.
