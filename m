From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build for Glibc
Date: Mon, 03 Nov 2025 18:13:50 +0000
Message-ID: <458027.c3481872244@nixpkgs.nixlore.dev>
In-Reply-To: <458027@nixpkgs.nixlore.dev>
References: <458027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458027#issuecomment-3481872244
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah seems there is more pie related things in that tree than just the flag drop, and the flag drop alone breaks.

Yeah, without earlier changes to wrappers the flag drop is broken. Probably combining with #442510 would fix it, but since it's fine on staging-next no need to investigate further.
