From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 05:50:49 +0000
Message-ID: <448617.c3368775621@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368775621
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I thought I had a drive failure because I was seeing a _lot_ more kernel logs than normal and I thought I spotted some read errors. Interestingly I was also having issues with my previous generation (which was working fine before I tried to boot the new generation), and I am having no such issues with my new drive on a nearly identical config (other than using btrfs instead of ext4 and allocating some more space to swap). The 'drive failure' manifested after the first reboot after updating my nixpkgs, which I chalked up to coincidence and the fact I only really ever reboot when I rebuild my config.
