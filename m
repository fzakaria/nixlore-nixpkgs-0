From: "AndrezHP" <AndrezHP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages may fail to compile with GCC 15
Date: Sat, 03 Jan 2026 17:33:50 +0000
Message-ID: <475479.c3707226472@nixpkgs.nixlore.dev>
In-Reply-To: <475479@nixpkgs.nixlore.dev>
References: <475479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475479#issuecomment-3707226472
X-GitHub-Login: AndrezHP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Warnings get missed, and most packages should just work with minor if any changes. Some of ‌these fixes are things that should have been fixed prior. Opting in for tens of thousands of packages would be a waste of time. This is just how gcc upgrades go.

"Fixing things that should have been fixed" doesn't really explain anything. It just doesn't seem right that people should run around and apply patches to projects (that probably they aren't necessarily maintainers on) just so it can compile with a newer gcc version than the original project would allow. What exactly is gained here?
