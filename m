From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: drop
Date: Sun, 28 Dec 2025 16:30:17 +0000
Message-ID: <474598.c3694869091@nixpkgs.nixlore.dev>
In-Reply-To: <474598@nixpkgs.nixlore.dev>
References: <474598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474598#issuecomment-3694869091
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, removing packages can be done directly on the `master` branch; the `staging` branch is only used when it would trigger a large number of package rebuilds.

I chose staging-next because that's where I caught the error during fixing some packages that failed due to gcc15. Since the package is still building fine on master, dropping it in staging-next first felt like it followed the natural logical flow of the fix. I'll be submitting a separate PR to finish the drop on master.
