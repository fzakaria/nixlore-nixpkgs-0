From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Thu, 31 Jul 2025 00:21:39 +0000
Message-ID: <428972.c3138205068@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3138205068
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to have broken my little module to skip asking for the username in tty1. https://gitlab.com/fazzi/nixohess/-/blob/main/modules/core/boot/tty1SkipUsername.nix?ref_type=heads

Is there any quick change I can make to get this back into working order? Currently its causing boot messages to not be cleared and it then still asks for the username. Below is a photo of what that looks like:

https://github.com/user-attachments/assets/37e7997b-6ebf-464a-b130-748eca9b1607

the login prompt is in the middle of the boot messages.
