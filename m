From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: llvm.dev
Date: Tue, 28 Oct 2025 04:48:26 +0000
Message-ID: <456247.c3454545793@nixpkgs.nixlore.dev>
In-Reply-To: <456247@nixpkgs.nixlore.dev>
References: <456247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456247#issuecomment-3454545793
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An obvious solution to me would be to just run `substituteInPlace`. However, I think it would be nice to get upstream a proper solution so other projects can take advantage of reproducibility.
