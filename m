From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Thu, 13 Aug 2026 19:04:53 +0000
Message-ID: <538223.c5285174286@nixpkgs.nixlore.dev>
In-Reply-To: <538223@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#issuecomment-5285174286
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, the default `fmt` version inside nixpkgs was changed, which broke the build. So I just removed it from buildInputs and let nanoboyadvance use its own vendored fmt.

The build is currently broken on master as well so I'll probably merge this soon.
