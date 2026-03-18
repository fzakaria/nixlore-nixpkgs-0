From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx: split C and Rust versions, Rust 1.0.20 -> 1.1.0, C 1.0.20 -> unstable
Date: Wed, 18 Mar 2026 06:58:59 +0000
Message-ID: <500648.c4080183208@nixpkgs.nixlore.dev>
In-Reply-To: <500648@nixpkgs.nixlore.dev>
References: <500648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500648#issuecomment-4080183208
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I resurrected a little trick we used to do in Jovian to spare anyone in the future from having to deal with this - the scheduler packages now know what schedulers are in them, and will fail to build if the list isn't up to date; the module can then just pull from the configured package's list of schedulers - as a nice bonus, should you ever want to provide a different version or whatever, it'll still do the right thing.
