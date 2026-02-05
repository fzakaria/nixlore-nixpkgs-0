From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Thu, 05 Feb 2026 05:26:38 +0000
Message-ID: <486164.c3851165982@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3851165982
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd why was this closed? The logging issue is certainly not resolved...

I'm not sure how to figure out when the issue started without cloning the entirety of nixpkgs, but I'm really sure why it's important to know that given that the issue is that beeper is sending *debug* info to the journal. Arguably the only info going to journal should be warn and above, so this feels like it should be a relatively straightforward logging level change (which I would make myself if I knew how).
