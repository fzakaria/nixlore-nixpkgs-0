From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] gnome: 50.5 -> 50.6
Date: Wed, 04 Nov 2026 16:14:51 +0000
Message-ID: <575751.r5771710478@nixpkgs.nixlore.dev>
In-Reply-To: <575751@nixpkgs.nixlore.dev>
References: <575751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575751#pullrequestreview-5771710478
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Checked the diff
- Checked the changelogs, all changes look unproblematic
- Builds fine on `x86_64-linux`
  - `msitools` also [fails on Hydra](https://hydra.nixos.org/build/351154809).
  - `ltspice` is unfree.
  
Haven't had the opportunity to test this in a VM.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
