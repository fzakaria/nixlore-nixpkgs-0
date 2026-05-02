From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: 580.126.09 -> 580.159.03
Date: Sat, 02 May 2026 11:14:15 +0000
Message-ID: <515826.c4363664314@nixpkgs.nixlore.dev>
In-Reply-To: <515826@nixpkgs.nixlore.dev>
References: <515826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515826#issuecomment-4363664314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/cuda-maintainers This is the default 'dc' driver, and I noticed it is built for cuda 13.x. While the default `cudaPackages` appears to be 12.9 at the moment. This doesn't change anything since the 580.126.09 driver was 13.x as well.

Thanks. Glad that this isn't a problem for us. The cuda 12->13 bump in nixpkgs will definitely not occur before 26.05. I'm planning to work on it in ~June. Also, we're still very much hardware bound which makes proper testing really hard for now.
