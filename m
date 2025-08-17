From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezord: systemd unit crashes when device is not plugged in
Date: Sun, 17 Aug 2025 13:05:18 +0000
Message-ID: <434125.c3194375114@nixpkgs.nixlore.dev>
In-Reply-To: <434125@nixpkgs.nixlore.dev>
References: <434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434125#issuecomment-3194375114
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also running into this, thanks for opening! I wasn't aware of the fix of restarting the service with the device plugged in.

I think this might be the same issue (unresolved): https://github.com/trezor/trezord-go/issues/306.

It looks like we're both on `aarch64-linux` Asahi systems - I wonder if the issue has something to do with the interaction between Asahi and the trezord service's use of libusb 🤔
