From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include all rules from systemd in /etc
Date: Sat, 05 Sep 2026 15:05:11 +0000
Message-ID: <559314.c5552687293@nixpkgs.nixlore.dev>
In-Reply-To: <559314@nixpkgs.nixlore.dev>
References: <559314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559314#issuecomment-5552687293
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change systemdMinimal for systemd because it doesn't contain the uaccess builtin. Now all systemd tests pass both on the staging-nixos branch as well as with `0003-add-rootprefix-to-lookup-dir-paths.patch` removed from systemd.
