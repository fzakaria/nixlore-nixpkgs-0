From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Sun, 24 May 2026 20:59:23 +0000
Message-ID: <519925.c4529945788@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#issuecomment-4529945788
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm needs some work :c

New deps rocprofiler-sdk and amdsmi to add to the rocmtoolkit join, and a gnarly OMP symbol conflict with something librocprofiler-sdk.so exports that I'm not yet sure what to do about.
