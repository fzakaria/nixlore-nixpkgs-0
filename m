From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages_3_4.nokogiri: use llvmPackages_19.stdenv
Date: Sun, 12 Oct 2025 16:12:59 +0000
Message-ID: <450512.c3394790845@nixpkgs.nixlore.dev>
In-Reply-To: <450512@nixpkgs.nixlore.dev>
References: <450512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450512#issuecomment-3394790845
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/451386 fixes the root cause here; it’ll have to go to `staging-next`, so this could still be merged temporarily and reverted on `staging-next` if the fix is urgent, but the underlying problem here would potentially affect lots of other native extensions too.
