From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of system libraries in Rust crates
Date: Thu, 29 Oct 2026 13:21:49 +0000
Message-ID: <570943.c6497841245@nixpkgs.nixlore.dev>
In-Reply-To: <570943@nixpkgs.nixlore.dev>
References: <570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570943#issuecomment-6497841245
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: https://github.com/NixOS/nixpkgs/pull/537108 is now on staging-next (#580394). we expect a decent bit of breakage, but this should be okay to fix. if you'd like to verify that anything on this list is a true positive, you can just try to build those packages on current staging-next. if they fail, you know it's not a false positive. then feel free to send a pr, to master or staging-next. i'll do my best to keep on top of prs targeted at staging-next over the next few days.

EDIT: this is now on master, please send all fixes to master
