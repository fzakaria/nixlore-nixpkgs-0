From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exclude `networking.stevenblack` hosts from auto-complete
Date: Mon, 02 Nov 2026 03:40:56 +0000
Message-ID: <581759.c6568493184@nixpkgs.nixlore.dev>
In-Reply-To: <581759@nixpkgs.nixlore.dev>
References: <581759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581759#issuecomment-6568493184
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on this being an issue, but there are also some other ways to solve this. One option might be to run a local DNS resolver instead of having them in `/etc/hosts`. Another would be to overwrite the autocomplete values for hosts entries (e.g. using `zstyle`).
