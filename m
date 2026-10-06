From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iwd: iwd should load pkcs8_key_parser kernel module
Date: Tue, 06 Oct 2026 15:08:35 +0000
Message-ID: <564013.c6019223481@nixpkgs.nixlore.dev>
In-Reply-To: <564013@nixpkgs.nixlore.dev>
References: <564013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564013#issuecomment-6019223481
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ the `l_key_decrypt fails with` issue i have mentioned above happens after having loaded the module using modprobe. this appears to be coming from inside of the kernel's crypto impl. hence why i am asking if there it further config necessary for pkcs8 to work (other than loading the module)
