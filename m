From: "weihanglo" <weihanglo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo: native fish completion (CARGO_COMPLETE) breaks file path completion after '--'
Date: Sun, 26 Jul 2026 13:24:17 +0000
Message-ID: <545180.c5083660400@nixpkgs.nixlore.dev>
In-Reply-To: <545180@nixpkgs.nixlore.dev>
References: <545180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545180#issuecomment-5083660400
X-GitHub-Login: weihanglo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The inability to complete file paths after -- is a long-standing upstream issue: https://github.com/rust-lang/cargo/issues/3184

That issue is unrelated to the unstable dynamic completion feature FYI. It was about the static hand-written one. 

While I don't have preference here, I am both a nix + fish user and cargo maintainer. Would love to see a way to stabilize dynamic completion in Cargo. @gmarti could you make an issue in rust-lang/cargo repo with reproducer for the lack of features?
