From: "jcstryker" <jcstryker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: updated zfs snapshotter support for k3s
Date: Mon, 22 Sep 2025 20:37:27 +0000
Message-ID: <439993.c3321408529@nixpkgs.nixlore.dev>
In-Reply-To: <439993@nixpkgs.nixlore.dev>
References: <439993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439993#issuecomment-3321408529
X-GitHub-Login: jcstryker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj so I had initially followed those steps to enable zfs with external containerd and was not able to produce a successful deployment - thus after deeper investigation I discovered the native support in k3s' containerd

I would suggest we remove it for now
