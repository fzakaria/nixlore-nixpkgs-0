From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm: Memory access fault on Strix Halo AMD RYZEN AI MAX+ 395 w/ Radeon 8060S (GFX1151)
Date: Wed, 24 Dec 2025 22:47:25 +0000
Message-ID: <472876.c3690581542@nixpkgs.nixlore.dev>
In-Reply-To: <472876@nixpkgs.nixlore.dev>
References: <472876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472876#issuecomment-3690581542
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error CHN-beta hit with the firmware revert is just `dummy_input = torch.randn(1, input_dim)` needs to be moved `.to(device)` too.  
I'll close this issue as resolved by #472914 shortly if I'm able to confirm that.
