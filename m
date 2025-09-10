From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: initialize 4.0.1 as spark_4_0 and update default vers.
Date: Wed, 10 Sep 2025 10:42:14 +0000
Message-ID: <441064.c3274365164@nixpkgs.nixlore.dev>
In-Reply-To: <441064@nixpkgs.nixlore.dev>
References: <441064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441064#issuecomment-3274365164
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is that spark inherits jdk versions from hadoop to avoid having multiple versions in a cluster. We have a couple of options here. We could try to bump jdk on Hadoop, or decouple the jdk versions for spark. The former solution is preferred. I'm testing it out now.
