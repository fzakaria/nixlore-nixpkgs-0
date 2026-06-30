From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 14:52:32 +0000
Message-ID: <537075.c4844826619@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4844826619
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build because all the phases are now no-ops. Since upstream uses Automake, I tried to add it to the `buildInputs`, but that resulted in infinite recursion. Please advise if you know how to build this.
