From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Thu, 04 Sep 2025 16:11:15 +0000
Message-ID: <439547.c3254453216@nixpkgs.nixlore.dev>
In-Reply-To: <439547@nixpkgs.nixlore.dev>
References: <439547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439547#issuecomment-3254453216
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick & hackily: Using the env var, we could use a `file://` URL and let it point to the downloaded archive
Probably the proper way: Building mozjs ourselves as an extra package, given that it produces outputs and is meaningfully separable from servo itself?
