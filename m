From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: fix building on darwin
Date: Tue, 05 Aug 2025 23:31:07 +0000
Message-ID: <431276.c3156922341@nixpkgs.nixlore.dev>
In-Reply-To: <431276@nixpkgs.nixlore.dev>
References: <431276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431276#issuecomment-3156922341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of making the diff small, I've just added a guard to `runtimeDependencies` and have kept the `openh264` override only for Linux targets since I don't know how to do the same for Darwin.
