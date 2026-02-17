From: "pixel-87" <pixel-87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 15:21:58 +0000
Message-ID: <491357.c3915345039@nixpkgs.nixlore.dev>
In-Reply-To: <491357@nixpkgs.nixlore.dev>
References: <491357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491357#issuecomment-3915345039
X-GitHub-Login: pixel-87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For compliance we just need to remove the `.png` extension right? 

Maybe you can add something like this to the post install.
`substituteInPlace $out/share/applications/torcs.desktop --replace-fail "Icon=torcs.png" "Icon=torcs"`

I went through `nixpkgs-review` and everything worked fine though even if it isn't technically compliant at the moment.
