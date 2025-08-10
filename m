From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Sun, 10 Aug 2025 16:20:21 +0000
Message-ID: <431307.c3172746624@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3172746624
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However with a strict sandbox Darwin build fails: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16862916259/job/47765766207#step:6:640

From what I understand, the error is the same I experienced with the other package; the scarce discussion that I found on this topic did not suggest much besides keeping sandbox either relaxed or (also the default in nix-darwin conf) off. I have seen that some packages build just fine with sandboxing on macs, though. That said, personally cannot fathom what triggers the error, so I don't know what to do about it.
