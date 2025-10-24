From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Fri, 24 Oct 2025 23:05:35 +0000
Message-ID: <449939.c3445175599@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3445175599
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the input so far!

@BridgeSenseDev and @S0AndS0: I'm quite confident your issues are not related to this one. The common symptom is a stopping system, freezing completely on boot, right after selecting the boot entry in systemd-boot. Means, the bootloader is fine, but the kernel doesn't start.

Everyone else: I haven't found the time yet to test my configuration in a virtual machine (or different hardware). Tomorrow might be that day though... or we'll just wait until 6.18 gets released 🤞🏼
