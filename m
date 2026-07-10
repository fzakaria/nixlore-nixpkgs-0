From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steelix: build grammars from source
Date: Fri, 10 Jul 2026 09:59:11 +0000
Message-ID: <540253.r4670417264@nixpkgs.nixlore.dev>
In-Reply-To: <540253@nixpkgs.nixlore.dev>
References: <540253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253#pullrequestreview-4670417264
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I can't read apparently 🙏 
Mark it as draft if it's not ready to be merged, do you plan to add the grammars in this PR?
By the way great job, thanks for taking care of this. I've tried manually downgrading the versions and running the two update scripts:
- steelix's derivation is correctly updated and the lockfile is generated exactly as the one from this PR
- for helix it fails because of the `gotmpl` grammar whose repo doesn't exist anymore apparently, the derivation as in nixpkgs still builds because the FOD has been cached, and I'm confident that the changes here are good. This is a pre-existing issue but feel free to address it here by changing the nixpkgs' grammar's owner from `dannylongeuay` to `ngalaiko`, it's basically a fork so the commit locked by the current helix overlay should work as intended. This is useful if we want to guarantee the the helix derivation can be built without https://cache.nixos.org
