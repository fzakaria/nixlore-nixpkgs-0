From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome-control-center
Date: Thu, 18 Jun 2026 20:06:01 +0000
Message-ID: <532819.c4745720705@nixpkgs.nixlore.dev>
In-Reply-To: <532819@nixpkgs.nixlore.dev>
References: <532819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532819#issuecomment-4745720705
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce locally on `x86_64-linux` either (cd24e4bb02bcbb2ca9d728fc9b9e6d505f3f4d98).

This might have something to do with the new Hydra queue runner, which has been causing some problems lately. See the [Hydra issue tracker](https://github.com/NixOS/hydra/issues?q=is%3Aissue%20state%3Aopen%20in%3Atitle%20hqr), e.g. https://github.com/NixOS/hydra/issues/1803, https://github.com/NixOS/hydra/issues/1804.
