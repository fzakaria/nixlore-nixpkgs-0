From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Thu, 15 Oct 2026 10:20:02 +0000
Message-ID: <569006.c6189809123@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-6189809123
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainers chose the [PR using a prebuilt binary Firefox](https://github.com/NixOS/nixpkgs/pull/572466) over this one. Soon™️ zotero will be unbroken on unstable.
You have to allow Firefox as insecure and unfree package, more precisely the string `firefox-esr-140-bin-unwrapped`.
