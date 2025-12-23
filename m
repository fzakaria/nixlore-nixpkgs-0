From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] footage: don't build on darwin
Date: Tue, 23 Dec 2025 15:43:08 +0000
Message-ID: <471127.c3687086117@nixpkgs.nixlore.dev>
In-Reply-To: <471127@nixpkgs.nixlore.dev>
References: <471127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471127#issuecomment-3687086117
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair question. I think the problem is more so that upstream does not expect Footage to be built on macOS. [This line](https://gitlab.com/adhami3310/Footage/-/blob/v1.3.2/Cargo.toml?ref_type=tags#L20) pulls in the `gdk4-x11` crate which from what I understand does not work on macOS. I am a bit out of my depth...
