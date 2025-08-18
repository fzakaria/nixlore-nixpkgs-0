From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Mon, 18 Aug 2025 05:10:27 +0000
Message-ID: <434574.c3195118082@nixpkgs.nixlore.dev>
In-Reply-To: <434574@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#issuecomment-3195118082
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure on the value of that NixOS test. Spinning up a VM to test that Nix’s strings interpolation works seems pretty wasteful. If a test were/needed to be written, shouldn’t it test that notification are actually happening with a client or something similar for this to provide value?
