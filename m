From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grist: gVisor error when using grist
Date: Sat, 26 Sep 2026 13:24:30 +0000
Message-ID: <567132.c5846628780@nixpkgs.nixlore.dev>
In-Reply-To: <567132@nixpkgs.nixlore.dev>
References: <567132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567132#issuecomment-5846628780
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested again the nixos test in an interactive fashion and I couldn't reproduce. Similarly the script in the test should catch those kind of errors as it created an empty document and writes to it. I guess there is something interfering with grist
