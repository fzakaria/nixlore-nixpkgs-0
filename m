From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 23 Sep 2026 05:28:07 +0000
Message-ID: <563730.c5789591930@nixpkgs.nixlore.dev>
In-Reply-To: <563730@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#issuecomment-5789591930
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Thanks for the review! I've added a new commit for river-channel (lifted and adapted from your PR somewhat, thanks for that :) ) I've also touched up some of the issues you raised.

I did end up having to pull out the git patch this time around because nix complained that the patch had already been applied and failed to build with it enabled.

With the patch removed, both packages were able to build properly and they appear to run fine on my side. Please feel free to pull down this MR and do some spot testing to be sure. I've not set up libinput or xcb properly yet in `config.rh`, so I'm not totally sure what to look for, but it sounds like you do.
