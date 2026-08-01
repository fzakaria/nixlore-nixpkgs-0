From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Sat, 01 Aug 2026 14:04:38 +0000
Message-ID: <520557.c5151762686@nixpkgs.nixlore.dev>
In-Reply-To: <520557@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#issuecomment-5151762686
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Hello ! Sorry for the delay in pinging you for another review. I wanted to wait for the latest cardwire release (0.11.0) since it introduced a GUI, desktop assets and fish completion. I wanted to make sure everything was properly packaged before merging into nixpkgs. It's ready for another review whenever you have a moment.

I also have a quick question, i'm currently working in migrating cardwire's eBPF code (C) to aya-ebpf (Rust). I read that there is a way to get the rust eBPF target working in nixpkgs (mitmproxy uses it). I just wanted to verify if that is still possible, and ask what modificationss i would need to make on cardwire's side to support it?

Thanks !
