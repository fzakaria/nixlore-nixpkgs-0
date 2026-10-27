From: "Novuchuu" <Novuchuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gparted fails to open
Date: Tue, 27 Oct 2026 06:57:03 +0000
Message-ID: <578944.c6435769589@nixpkgs.nixlore.dev>
In-Reply-To: <578944@nixpkgs.nixlore.dev>
References: <578944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578944#issuecomment-6435769589
X-GitHub-Login: Novuchuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldnt figure it out or reproduce it, im guessing it has something to do with wayland

A tempoary fix would be adding that pkexec command as a bash alias just so you have something working

things you could try: 
- At the SDDM login screen you could try a x11 DE and see if gparted works then (to see if you could narrow down the problem too wayland)
- Trying nixos-unstable channel might be worth a shot, though that's more of just a shot in the dark
