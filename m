From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: patchelf may break libraries when used with separateDebugInfo
Date: Thu, 21 Aug 2025 18:12:38 +0000
Message-ID: <434101.c3211615334@nixpkgs.nixlore.dev>
In-Reply-To: <434101@nixpkgs.nixlore.dev>
References: <434101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434101#issuecomment-3211615334
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I was hoping that #433210 would resolve this issue, but it didn't seem to include whatever changed between `patchelf` and `patchelfUnstable` that did fix this.

What's necessary to do an upgrade to the latest release of `patchelf`?
