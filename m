From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: reinstate Rust
Date: Sat, 23 Aug 2025 18:09:08 +0000
Message-ID: <436245.r3148622928@nixpkgs.nixlore.dev>
In-Reply-To: <436245@nixpkgs.nixlore.dev>
References: <436245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436245#pullrequestreview-3148622928
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yay, my Rust modules are back!

And a guide might have helped me find the problem faster. I had narrowed it down to being related to structuredAttrs but didn't know this difference until now. The nixpkgs manual talks a lot about spaces and not spaces, but nothing about environment variables.

At least I learned something, thanks all.

Also for history, the breakage was merged in https://github.com/NixOS/nixpkgs/pull/423933 .

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
