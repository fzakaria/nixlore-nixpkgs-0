From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: drop
Date: Wed, 27 Aug 2025 12:58:25 +0000
Message-ID: <437435.c3228109924@nixpkgs.nixlore.dev>
In-Reply-To: <437435@nixpkgs.nixlore.dev>
References: <437435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437435#issuecomment-3228109924
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're wondering what LUCI is, here's [the blurb](https://chromium.googlesource.com/infra/infra/+/main/doc/users/services/about_luci.md):

> Welcome to LUCI!
>
> LUCI is a replacement for Buildbot that runs primarily on the Google Cloud Platform and is designed to scale well for large projects.
>
> LUCI is the CI system for the Chromium project. All Chromium developers should already be using the LUCI UI ([ci.chromium.org](https://ci.chromium.org/)).
>
> For more public information, see [luci-py README.md](https://chromium.googlesource.com/infra/luci/luci-py/+/refs/heads/main/README.md). For Googlers, see go/luci.

It's sort of public, sort of private, and is _extremely_ Google-centric. Neat software, just not packaged for Nix yet... and I suspect never will be unless someone actually uses it outside of the Googleplex.
