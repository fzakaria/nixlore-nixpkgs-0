From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.5.1-5 -> 4.5.1-6
Date: Thu, 29 Jan 2026 15:17:23 +0000
Message-ID: <484387.c3818344712@nixpkgs.nixlore.dev>
In-Reply-To: <484387@nixpkgs.nixlore.dev>
References: <484387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484387#issuecomment-3818344712
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is fishy with unblob on aarch64-linux, it looks like pyperscan returns bogus results.

also evaluation for aarch64-darwin did not complete as it was stuck on building diffoscope
