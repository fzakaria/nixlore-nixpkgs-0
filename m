From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: fix inverted tun.device length assertion
Date: Mon, 21 Sep 2026 22:36:35 +0000
Message-ID: <565501.c5768473002@nixpkgs.nixlore.dev>
In-Reply-To: <565501@nixpkgs.nixlore.dev>
References: <565501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565501#issuecomment-5768473002
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for finding and reporting the issue and then even proposing a fix :)

I'm a bit reluctant with regards to adding the test. I'm generally quite a fan of NixOS Tests but you've got to keep in mind that they're run by hydra.nixos.org quite often. So there should be some value in every test case. And just testing that not having a tun device is possible seems a bit much.
That's not a hard no from my side but it does feel like something that should be at least mentioned :see_no_evil:
