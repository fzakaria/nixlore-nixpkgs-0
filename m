From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.14.1 -> 1.15.0
Date: Thu, 24 Sep 2026 23:28:47 +0000
Message-ID: <559339.c5823966573@nixpkgs.nixlore.dev>
In-Reply-To: <559339@nixpkgs.nixlore.dev>
References: <559339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559339#issuecomment-5823966573
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't use fuzzel, but note: this fixes the build of fuzzel in the current staging-next #566094 (because this includes https://codeberg.org/dnkl/fuzzel/commit/dfcc118a410d8e6c62885c8ee9326c8246466fbd). fuzzel will fail to build once that is merged without this update.
