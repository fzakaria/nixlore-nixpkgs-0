From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise: init at 1.1.0
Date: Tue, 07 Oct 2025 04:47:13 +0000
Message-ID: <449342.c3375179986@nixpkgs.nixlore.dev>
In-Reply-To: <449342@nixpkgs.nixlore.dev>
References: <449342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342#issuecomment-3375179986
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to apologize! Making mistakes is how we learn. I apologize if I came off as harsh. Contributing new packages like this is the perfect way to learn.

One piece of feedback you haven't addressed is this: is there a reason why you are using stdenv.mkDerivation instead of `buildGoModule`? 

We typically prefer to build from source in Nixpkgs for many reasons (one of the big ones IMO being tests).
