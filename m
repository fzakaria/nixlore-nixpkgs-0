From: "Nxllpointer" <Nxllpointer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Thu, 26 Nov 2026 21:03:13 +0000
Message-ID: <562711.c7203338316@nixpkgs.nixlore.dev>
In-Reply-To: <562711@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#issuecomment-7203338316
X-GitHub-Login: Nxllpointer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @imnotpoz, I just played on your build for about half an hour and had no issues. Running stable at above 1000 FPS. I am on nixos-unstable x86_64-linux Hyprland with a Radeon RX 7600. Thanks for your persistent effort! Code wise the PR also seems sane, however I believe using the autoPatchelfHook for dlopen dependencies is the more idiomatic approach rather than a custom fixup? See https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/autopatchelf.section.md
