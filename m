From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scenefx: split into scenefx_0_4 and scenefx_0_5, update mango and swayfx
Date: Thu, 09 Jul 2026 12:58:25 +0000
Message-ID: <539969.r4663122304@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969#pullrequestreview-4663122304
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to the package itself is good and builds, thanks!

However, as far as I know this is only consumed by swayfx which currently requires scenefx-0.4, i.e. swayfx will fail to build if we push it as is
