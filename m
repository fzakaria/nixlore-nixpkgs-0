From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcache-tools: 1.0.8 -> 1.1
Date: Fri, 12 Sep 2025 09:28:07 +0000
Message-ID: <441847.c3284493246@nixpkgs.nixlore.dev>
In-Reply-To: <441847@nixpkgs.nixlore.dev>
References: <441847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441847#issuecomment-3284493246
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the test is failing on aarch64-linux‽ The log smells like a race condition. Given that this is still an improvement over the status quo, I'm inclined to merge anyway but it'd be great if you could take a look.
