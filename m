From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Tue, 02 Sep 2025 08:27:21 +0000
Message-ID: <432492.c3244330759@nixpkgs.nixlore.dev>
In-Reply-To: <432492@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#issuecomment-3244330759
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest moving the V7.0 update to a separate PR. I have tried to update nfs-ganesha myself to V7.0 and there are some
complications in building it w/o the monitoring as it also needs `prometheus-cpp-lite` for monitoring, which is not yet packaged (and it does not build with monitoring turned off).
