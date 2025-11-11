From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add better `lib.dirOf`
Date: Tue, 11 Nov 2025 16:41:04 +0000
Message-ID: <460086.c3517803814@nixpkgs.nixlore.dev>
In-Reply-To: <460086@nixpkgs.nixlore.dev>
References: <460086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460086#issuecomment-3517803814
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra That's because changes to `builtins` behavior cause changes to the behavior of existing expressions, regressing evaluation reproducibility.
