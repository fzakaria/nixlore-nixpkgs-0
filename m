From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Fri, 02 Oct 2026 16:49:01 +0000
Message-ID: <569341.c5957036244@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#issuecomment-5957036244
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to make the PR!

1. The gdbuspp patch makes sense. Hopefully upstream cuts a v4 release soon.
2. I'll have to double check the openvpn changes as I haven't looked into that derivation
3. Do we want `-Wno-error=...` instead of patches? The gcc15 comment in gdbuspp suggests the previous fix was to just demote the warning

I'll defer reviewing to someone who's more regular/the listed maintainers
