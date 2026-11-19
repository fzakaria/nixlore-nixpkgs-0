From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2026-11-03 -> 0-unstable-2026-11-17
Date: Thu, 19 Nov 2026 10:37:35 +0000
Message-ID: <589449.c7006673316@nixpkgs.nixlore.dev>
In-Reply-To: <589449@nixpkgs.nixlore.dev>
References: <589449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589449#issuecomment-7006673316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it's correct that the rewrite should not be backported.
> 
> A insecure hydra on stable with no way to fix except doing the major update _right now_ is awful. Especially with no notice period! And btw it's also not marked as insecure, also after [GHSA-rqvm-hhh5-vrx7](https://github.com/NixOS/hydra/security/advisories/GHSA-rqvm-hhh5-vrx7) 🤷 More care with such security vulnerabilities would be appreciated for people that are not able to drive unstable or just dedicate their time and that's even though I knew that vuln was coming.
> 
> I at least backported the actual fixes from the commit, however I have no idea how to get the test instrumentation to work, it always fails for me during initialization. As I don't have any knowledge in either Perl or hydra source code, here's my patch but use at your own risk.
> 
> [GHSA-xm8w-76wm-c4h3.patch](https://github.com/user-attachments/files/35016199/GHSA-xm8w-76wm-c4h3.patch)

Hi!
I agree, this is far from ideal. For context, I was not "maintaining" hydra on nixpkgs until recently, when I packaged the Rust rewrite.
I will proceed to marking it as unstable on 26.05.
EDIT: opened #590346.
