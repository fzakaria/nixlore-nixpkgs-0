From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs-slim_26.x86_64-linux
Date: Fri, 18 Sep 2026 13:50:23 +0000
Message-ID: <564449.c5730954047@nixpkgs.nixlore.dev>
In-Reply-To: <564449@nixpkgs.nixlore.dev>
References: <564449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564449#issuecomment-5730954047
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce on aarch64-linux as well, and https://github.com/nodejs/node/pull/66104 seems to fix the issue for me.
