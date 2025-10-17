From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: disable tests that fail on Darwin
Date: Fri, 17 Oct 2025 00:26:27 +0000
Message-ID: <452044.c3413341053@nixpkgs.nixlore.dev>
In-Reply-To: <452044@nixpkgs.nixlore.dev>
References: <452044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452044#issuecomment-3413341053
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was unable to reproduce it on my x86 box

For what it's worth, assuming we're talking about [this error](https://hydra.nixos.org/build/309175381/nixlog/1), I just had it happen on my x86_64-darwin machine. (Couldn't figure out why it was even trying to install `sbcl` at first - turns out it's a _very_ transitive dependency of `whisperx`.) Anything I can do to help track it down?
