From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: disable LTO on aarch64
Date: Tue, 13 Oct 2026 22:15:03 +0000
Message-ID: <573300.c6156341893@nixpkgs.nixlore.dev>
In-Reply-To: <573300@nixpkgs.nixlore.dev>
References: <573300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573300#issuecomment-6156341893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, one more thing. You are saying is SVE related, but I haven't seen any indication for that diagnosis yet. And disabling LTO as a workaround is a pretty blunt workaround.

Can you capture the exact instruction at the program counter when you hit the SIGILL?
