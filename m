From: "brancengregory" <brancengregory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rv: init at 0.23.1
Date: Thu, 15 Oct 2026 18:08:23 +0000
Message-ID: <573525.c6198950844@nixpkgs.nixlore.dev>
In-Reply-To: <573525@nixpkgs.nixlore.dev>
References: <573525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573525#issuecomment-6198950844
X-GitHub-Login: brancengregory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BerriJ That is the conclusion I've come to as well. My team uses this hybrid approach. You can see our template devshell here if you are interested. It does come with many system libraries and various environment variables that make nix + rv + positron (among other tools) "just work" for our analysts

https://github.com/openjusticeok/flakes/blob/main/base/flake.nix

Thanks for reviewing!
