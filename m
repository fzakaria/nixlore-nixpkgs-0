From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmtime: binary missing from PATH
Date: Tue, 07 Oct 2025 20:55:23 +0000
Message-ID: <449638.c3378691196@nixpkgs.nixlore.dev>
In-Reply-To: <449638@nixpkgs.nixlore.dev>
References: <449638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449638#issuecomment-3378691196
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the details & pinging me in the PR! 🙂
Don't really know how I didn't run into this earlier, I guess a hack to make it work right now would be to explicitly refer to `wasmtime.out`.
It's a bit ironic that I didn't want to move the binaries to `wasmtime.bin` because I was worried of breaking it for people who were using `wasmtime.out` somewhere, and broke this instead - sorry about that.
