From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Wed, 15 Oct 2025 20:32:45 +0000
Message-ID: <447819.c3408172868@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3408172868
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could merge the two together? I note yours doesn't install `udev` rules, or have distinct `propagatedBuildInputs`/`buildInputs`, which may affect `mtkclient`.

I'll pull in the udev stuff, although `50-android.rules` is going to be obsolete once systemd 258 lands (which might very well be before `mtkclient` gets merged given the existing timeline).

As for the `propagatedBuildInputs` stuff, that sounds kind of excessive. Is there anything that actually breaks if all the Python dependencies are not propagated?
