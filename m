From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Mon, 29 Jun 2026 07:20:31 +0000
Message-ID: <536261.c4829950084@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-4829950084
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I rebuilded my derivation in `build-vm` mode to start from zero and I didn't observe that...

https://github.com/user-attachments/assets/e4b5582d-7e5d-40c8-a188-554b4614279f

I already added the `sed` on the `.desktop` in your derivation in this PR but without it has the same behaviour.

So it is quite strange if it is written in the code.

I let you build my derivation to compare the result.

No problem for me in Google Chrome.
