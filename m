From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Fri, 02 Oct 2026 17:09:11 +0000
Message-ID: <569341.c5957438310@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#issuecomment-5957438310
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3. Do we want `-Wno-error=...` instead of patches? The gcc15 comment in gdbuspp suggests the previous fix was to just demote the warning

I was considering that too, but I chose the patches as they are more targeted and I don't really like `-Wno-error`. Also, the patches will fail to apply after the next update, as a reminder to remove them. If I add `-Wno-error=…`, it might stick even after automatic updates.

That said, I don't feel strongly about it, and would be happy to change it if needed.
