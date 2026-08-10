From: "Pulsar33550336" <Pulsar33550336@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo
Date: Mon, 10 Aug 2026 09:26:48 +0000
Message-ID: <536508.c5238339345@nixpkgs.nixlore.dev>
In-Reply-To: <536508@nixpkgs.nixlore.dev>
References: <536508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536508#issuecomment-5238339345
X-GitHub-Login: Pulsar33550336
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > pkexec must be setuid root
> 
> `pkexec` setuid wrapper needs [opt-in](https://github.com/NixOS/nixpkgs/commit/e88efa73069adf9abd9b0e78d10a1367560728d2) using `security.polkit.enablePkexecWrapper` on nixos unstable.

That looks like this issue should be resolved. @Quackification
