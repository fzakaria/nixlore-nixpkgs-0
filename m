From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sat, 25 Oct 2025 20:03:46 +0000
Message-ID: <448456.c3447735662@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3447735662
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably unrelated issue: If you have `opencomposite` set up for VR via config in `~/.config/openvr` resolve will hang forever trying to create a new project.

I can repro hanging on loading a project but I can't repro rolling back #444860 fixing it 😕, using `rocmPackages.clr.icd` from 45716e15255c487517db4e66c258af97f6bebfcc still hangs. Using an nvidia ICD works.
