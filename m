From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Sat, 06 Dec 2025 10:04:37 +0000
Message-ID: <468273.c3619837062@nixpkgs.nixlore.dev>
In-Reply-To: <468273@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#issuecomment-3619837062
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that hwloc is an optional dependency of onetbb, which is used for building tbbbind.
