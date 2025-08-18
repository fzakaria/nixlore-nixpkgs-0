From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezord: systemd unit crashes when device is not plugged in
Date: Mon, 18 Aug 2025 04:38:35 +0000
Message-ID: <434125.c3195074042@nixpkgs.nixlore.dev>
In-Reply-To: <434125@nixpkgs.nixlore.dev>
References: <434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434125#issuecomment-3195074042
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also running into this, thanks for opening! I wasn't aware of the fix of restarting the service with the device plugged in.
> 
> I think this might be the same issue (unresolved): [trezor/trezord-go#306](https://github.com/trezor/trezord-go/issues/306).
> 
> It looks like we're both on `aarch64-linux` Asahi systems - I wonder if the issue has something to do with the interaction between Asahi and the trezord service's use of libusb 🤔

Ah, I did not see your issue before opening this one! That does seem like the same bug. If someone can confirm that this replicates on a different distro I think that this can be closed as it isn't a nixpkgs problem.
