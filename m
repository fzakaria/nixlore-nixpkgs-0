From: "teelerr" <teelerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Booting stuck at "Reached target graphical interface" after installing nvidia proprietary drivers (FIXED)
Date: Mon, 12 Jan 2026 05:36:46 +0000
Message-ID: <479245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479245
X-GitHub-Login: teelerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed NixOS today and everything worked fine until I installed nvidia drivers for my GTX 950M. It seems to be stuck at the "Reached graphical interface". When I switched to tty and did nvidia-smi it does show and output (Driver version 580.119.02) im not sure what is this about since Ive never had this issue. I hope I can get help on this. Im not sure what logs to post here as I don't know whats the problem but feel free to ask whats needed to troubleshoot this.

FIX:
There was a problem in my nix configuration file. Just follow the nix os nvidia driver guide and you'll be fine. It works now

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479245
