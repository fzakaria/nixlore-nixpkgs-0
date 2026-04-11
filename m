From: "OFFTKP" <OFFTKP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Sat, 11 Apr 2026 21:57:07 +0000
Message-ID: <499514.c4230248711@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4230248711
X-GitHub-Login: OFFTKP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eljamm Thanks for your work. One thing I notice about the test results is that all the 32-bit ones fail. Could it be that we don't install binfmt_misc for 32-bit ELFs correctly?
