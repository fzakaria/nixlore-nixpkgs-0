From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 20:23:01 +0000
Message-ID: <521761.c4491724955@nixpkgs.nixlore.dev>
In-Reply-To: <521761@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#issuecomment-4491724955
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run` already works on linux, feel free to add to properly expose the bin for macos. I'm not sure how this is supposed to be done on macos, but I remember having to use `makeWrapper` in another package to get it to work.
