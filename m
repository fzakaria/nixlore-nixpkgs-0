From: "sinelaw" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Wed, 31 Dec 2025 08:19:01 +0000
Message-ID: <475139.c3701709411@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3701709411
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the binary does embed the builtin plugins, so it should work without copying plugins/ into the nix package. Would be best to double-check this - when starting the binary the commands like "live grep" should be available in the command palette. Or if we have a nix package I can try (and instructions on how to install, I'm not a nix user) then I can make sure.
