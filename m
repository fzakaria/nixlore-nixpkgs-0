From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Tue, 02 Sep 2025 07:51:42 +0000
Message-ID: <439105.c3244201766@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3244201766
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that's a result of [this](https://github.com/canonical/multipass/blob/921f07d668d5a4f8488a00cf3a1e70c8dc943cc4/src/platform/platform_linux.cpp#L471).

It'd be easy enough to patch that to use `/var/lib/multipass` which seems more appropriate, but I'm not certain it'd fix your issue. 

I'll can get a pull request up and some instructions for you to test if you're interested?
