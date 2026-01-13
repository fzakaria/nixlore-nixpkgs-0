From: "ghyde" <ghyde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss/nss_latest: Programs not installing
Date: Tue, 13 Jan 2026 15:43:17 +0000
Message-ID: <479445.c3745050243@nixpkgs.nixlore.dev>
In-Reply-To: <479445@nixpkgs.nixlore.dev>
References: <479445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479445#issuecomment-3745050243
X-GitHub-Login: ghyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Installing `nss.tools` worked.

When I search for NixOS packages, though, `nss.tools` returns [no results](https://search.nixos.org/packages?channel=25.11&query=nss.tools) for both the `25.11` and `unstable` channels. Is there a way to update the package database so that `nss.tools` is included, and `nss`/`nss_latest` don't include the applications in the "Programs provided" section?
