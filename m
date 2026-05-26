From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Tue, 26 May 2026 05:49:59 +0000
Message-ID: <523958.c4540716592@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4540716592
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually having a similar issue! Except for me it's Wine's DX12 and Gnome's ability to see the GPU as anything other than "Unknown", as well as being unable to use nvenc. `nvidia-smi` and DXVK work fine, though. On my end nothing changed between 25.11 and 26.05.
