From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Mon, 27 Oct 2025 07:01:03 +0000
Message-ID: <455594.c3449788569@nixpkgs.nixlore.dev>
In-Reply-To: <455594@nixpkgs.nixlore.dev>
References: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594#issuecomment-3449788569
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was unlucky today and just on a fresh boot by opening zen browser and opening a .nix file with nixd running in neovim I have been able to start the issues.

Here are the screenshots of `perf top`:

https://github.com/user-attachments/assets/64d49666-badd-4180-8c53-72175e0d73c4

https://github.com/user-attachments/assets/18997983-f920-4c9d-abe1-819bb2a4a6ef
