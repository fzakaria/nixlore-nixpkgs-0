From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: harden systemd service
Date: Mon, 01 Sep 2025 20:26:59 +0000
Message-ID: <438772.c3243211827@nixpkgs.nixlore.dev>
In-Reply-To: <438772@nixpkgs.nixlore.dev>
References: <438772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438772#issuecomment-3243211827
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I've also specified PrivateTmp = true (which helps reduce the blast radius of issues like [this](https://lix.systems/blog/2025-06-24-lix-cves/)), and this setting _will_ make that file be unavailable for FanControl.

alright, I guess if this gets pushed I can just override that to false then. I understand the security risks and all.
