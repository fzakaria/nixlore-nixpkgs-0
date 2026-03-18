From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2026.01.19.00 -> 2026.03.16.00
Date: Wed, 18 Mar 2026 11:27:22 +0000
Message-ID: <499286.c4081725820@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286#issuecomment-4081725820
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to the latest tag (as of writing) and should now have updated the full package set. Builds on `x86_64-linux` are already passing and `aarch64-linux` is pending.

I have made each update as a separate commit as some required more than just a version bump (removal of patches, some CMake adjustments). They can of course also be squashed if this is preferred.
