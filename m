From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] systemd: v257.9 -> v258
Date: Fri, 03 Oct 2025 04:10:32 +0000
Message-ID: <427968.c3364182253@nixpkgs.nixlore.dev>
In-Reply-To: <427968@nixpkgs.nixlore.dev>
References: <427968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427968#issuecomment-3364182253
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think you could integrate the `systemd-oomd` change from [this PR](https://github.com/NixOS/nixpkgs/pull/441918), as well as dropping the other After= dependency? Both were added to resolve a bug with upstream, but that's been fixed and merged with this systemd version.
