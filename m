From: "jcam3ron" <jcam3ron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Wed, 25 Mar 2026 05:02:34 +0000
Message-ID: <463989.c4123583103@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-4123583103
X-GitHub-Login: jcam3ron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else running into this issue - I was able to resolve it by setting `services.sunshine.capSysAdmin = false;`. In general this probably shouldn't be set anyway unless absolutely necessary, as it gives root privileges to sunshine.

It may not work for all [capture](https://docs.lizardbyte.dev/projects/sunshine/latest/md_docs_2configuration.html#capture) methods, but it works for me (I'm using `wlr`).
