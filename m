From: "Deathraymind" <Deathraymind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Tue, 30 Dec 2025 13:59:29 +0000
Message-ID: <469740.c3699434269@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-3699434269
X-GitHub-Login: Deathraymind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll circle back in a few days to find the commit. I was messing with the alvr source code building it from scratch. It's not that. I'm going to role back to nixos 24.11 next as I have a strong suspicion that it's related to the nixos graphics packages.. I've made sure my ffmpeg has vaapi support and everything checked out. But there is somthing nix is now doing that is just not playing nice with alvr. I have been using alvr for several years now and I noticed the jump from software encoding being the main thing people used to hardware and it's just such a substantial jump in fedelity. I do however think that steam link will be replacing alvr for me soon, as soon as I figure out how to get a wired adb connection like alvr running..
