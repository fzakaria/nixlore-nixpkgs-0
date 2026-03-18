From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 18 Mar 2026 03:15:33 +0000
Message-ID: <494583.c4079338895@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4079338895
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#500909 trying to see if I can help add some additional test coverage to ensure dashboard still works through the 19 -> 20 upgrade. It does seem like a wrapper for ceph-mgr might be useful to ensure python3 and radosgw-admin are available to the service. Hopefully this is helpful. Thanks to everyone who's been working on this upgrade.
