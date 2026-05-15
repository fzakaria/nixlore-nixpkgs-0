From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: No hardware key (yubikey) option on darwin
Date: Fri, 15 May 2026 04:45:42 +0000
Message-ID: <520227.c4456972205@nixpkgs.nixlore.dev>
In-Reply-To: <520227@nixpkgs.nixlore.dev>
References: <520227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520227#issuecomment-4456972205
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may or may not have fixed the issue with their RETVAL implementation. I'll open a PR soon for testing
It might be due to their environment using a different pcsclite in Xcode and types mismatching.
