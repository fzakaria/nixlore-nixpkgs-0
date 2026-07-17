From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: add riscv64-linux support
Date: Fri, 17 Jul 2026 15:24:06 +0000
Message-ID: <533574.c5004785175@nixpkgs.nixlore.dev>
In-Reply-To: <533574@nixpkgs.nixlore.dev>
References: <533574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533574#issuecomment-5004785175
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase and resolve conflicts please :)

https://github.com/user-attachments/assets/426cfefb-d616-4d6d-a435-dbc2e0dc93da

For the reasons Mynacol has outlined we probably wont backport this. (It's still very easy to point to unstable or a specific commit.)
If there's a security vuln raised for deno in the future we'll consider backporting this at the same time as any fix.
