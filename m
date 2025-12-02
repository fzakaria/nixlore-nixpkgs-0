From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dillo
Date: Tue, 02 Dec 2025 01:04:03 +0000
Message-ID: <466767.c3599648429@nixpkgs.nixlore.dev>
In-Reply-To: <466767@nixpkgs.nixlore.dev>
References: <466767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466767#issuecomment-3599648429
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the build configuration that enables using IPv6 by default hasn't been included in a release of dillo. I'm looking at the [refs page](https://git.dillo-browser.org/dillo/refs/?id=d8fbeee466e6ce08d950fd694d5e58065d2fee97) and I'm not seeing a 3.3.0 release. The changelog modified by the [commit you mentioned](https://git.dillo-browser.org/dillo/commit/?id=d8fbeee466e6ce08d950fd694d5e58065d2fee97), and, indeed, the [latest changelog](https://git.dillo-browser.org/dillo/tree/ChangeLog?id=097ad90e5bc83d71e417e851109deb190164cdaa) reports that 3.3.0 is unreleased. When 3.3.0 is released, @r-ryantm will automatically update it, similar to what happened in #374924.

Because of this, I'm closing this issue. If @r-ryantm fails to introduce an update PR, then you're welcome to resubmit. In the mean time, you can modify the [derivation present in nixpkgs](https://github.com/NixOS/nixpkgs/blob/52d3d40668db6d7d0582678150f849841fc77151/pkgs/by-name/di/dillo/package.nix) to fetch the latest version and build it.
