From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Fri, 09 Oct 2026 01:01:01 +0000
Message-ID: <549682.c6072099860@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#issuecomment-6072099860
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you report the issue or a fix upstream?

After some investigation, this occurs because `gradle_9` in nixos master is `9.8.0` whereas grimmory expects `9.7.1`.

When you build with `9.7.1` (the upstream's choice) there are no issues, but the jacoco error appears at only on the upgrade to `9.8.0`.

Should I be pushing for upstream to upgrade their gradle now with this sole change or merge as is and wait till upstream upgrades?
