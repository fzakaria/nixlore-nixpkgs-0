From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: fix port/host being ignored without changing settings
Date: Wed, 30 Sep 2026 00:30:11 +0000
Message-ID: <567875.c5901671579@nixpkgs.nixlore.dev>
In-Reply-To: <567875@nixpkgs.nixlore.dev>
References: <567875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567875#issuecomment-5901671579
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this was only meant as a short term solution but we can do the full settings migration now too: https://github.com/NixOS/nixpkgs/pull/568438.
To make it simpler, I deprecated older `schema_version`s.
