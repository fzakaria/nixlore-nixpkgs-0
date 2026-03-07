From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prek: 0.3.0 -> 0.3.4
Date: Sat, 07 Mar 2026 06:32:48 +0000
Message-ID: <497124.c4015732374@nixpkgs.nixlore.dev>
In-Reply-To: <497124@nixpkgs.nixlore.dev>
References: <497124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497124#issuecomment-4015732374
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @l0b0, you might want to take a look at this PR that we recently merged: https://github.com/NixOS/nixpkgs/pull/497147 -- tests are gone, as the exclusion list was too long and just blocked automatic upgrades. I was planning to rely on cargo-nextest ability to archive everything needed, and then run tests elsewhere, so I could write a NixOS tests for prek. That'll take a while, thus, if you want to try, please feel free.
