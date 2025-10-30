From: "epompeii" <epompeii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Thu, 30 Oct 2025 02:20:03 +0000
Message-ID: <456672.c3465868825@nixpkgs.nixlore.dev>
In-Reply-To: <456672@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#issuecomment-3465868825
X-GitHub-Login: epompeii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to have just the Bencher CLI (`bencher`) be the default install?

The Bencher CLI is by far the most commonly installed tool in the suite. Even for those running pure FOSS/self-hosted instances of Bencher, they will install the Bencher CLI hundreds if not thousands of times more than the API or Console server.

I would love to keep this step as simple as possible for [the CLI install guide](https://bencher.dev/docs/how-to/install-cli/).

Would it then be possible to have the API server and Console server be independently opt-in?
This would allow folks to put the API server and  Console server on different hosts as needed.

Are there any blockers you've run into getting Bencher to build for all of these platforms?

- x86_64-linux
- aarch64-linux
- x86_64-darwin
- aarch64-darwin

All of these platforms should be supported.
