From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Mon, 23 Feb 2026 09:09:29 +0000
Message-ID: <429189.r3839827547@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#pullrequestreview-3839827547
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eureka-cpu I'm planning to working on this, and I'm not aware of any other efforts.

### Self-review

Not quite the right approach in terms of `nixosTest`-class options, see accompanying review comment. Alternative option to `nodes` would do the job best for now, so more like how the containers work does it.

### MacOS

Requires significant rework to work well with aarch64-based VMs, as emilazy kindly explained earlier, in https://github.com/NixOS/nixpkgs/pull/429189#pullrequestreview-3069755619.
