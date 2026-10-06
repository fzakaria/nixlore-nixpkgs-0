From: "IQubic" <IQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Tue, 06 Oct 2026 16:37:02 +0000
Message-ID: <570550.c6020883414@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6020883414
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made a related issue where I am failing to update Archipelago https://github.com/NixOS/nixpkgs/issues/570932 This is a Python package and it seems to be using the default Python 3 SSL bindings everywhere. [Python SSL Bindings](https://docs.python.org/3/library/ssl.html)

I'm not sure of the best way to update this package, but I'm willing to get advice.
@pyrox0 I know you also help maintain the Archipelago package. Perhaps you also have some insight here?
Archipelago's Upstream repo can be found here: https://github.com/ArchipelagoMW/Archipelago/tree/main
