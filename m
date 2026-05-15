From: "Random-Scientist" <Random-Scientist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: No hardware key (yubikey) option on darwin
Date: Fri, 15 May 2026 00:37:03 +0000
Message-ID: <520227.c4455841841@nixpkgs.nixlore.dev>
In-Reply-To: <520227@nixpkgs.nixlore.dev>
References: <520227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520227#issuecomment-4455841841
X-GitHub-Login: Random-Scientist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, `/source/src/keys/drivers/YubiKeyInterfacePCSC.cpp:190:32` fails to build with an error with hardware key support enabled
