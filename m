From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nginxModules: upgrade to derivations
Date: Fri, 31 Jul 2026 18:19:26 +0000
Message-ID: <545717.r4830913183@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717#pullrequestreview-4830913183
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The following nginx builds are still broken:

* `nginxModules.pagespeed`
* `nginxModules.push-stream`
* `nginxModules.set-misc`
* `nginxModules.aws-auth`
* `nginxModules.fluentd`
* `nginxModules.lua-upstream`
* `nginxModules.naxsi`
* `nginxModules.video-thumbextractor`.
