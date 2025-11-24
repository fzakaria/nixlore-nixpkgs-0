From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Mon, 24 Nov 2025 15:05:12 +0000
Message-ID: <464392.c3571242299@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3571242299
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to update my nixpkgs and see if I can replicate. Since it looks like it might be `libgl`-related, if you're encountering this if you could post your GPU specs that could be helpful.

Update: I can reproduce, `Intel UHD Graphics 620 @ 1.10 GHz`. `greetd.service` complains that no client is connecting, but `cosmic-greeter-daemon.service` claims to be running. Will continue to investigate later.
