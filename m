From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-init: conflict with postBootCommands and powerUpCommands
Date: Tue, 06 Jan 2026 16:53:46 +0000
Message-ID: <474454.r3631679026@nixpkgs.nixlore.dev>
In-Reply-To: <474454@nixpkgs.nixlore.dev>
References: <474454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474454#pullrequestreview-3631679026
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks the nixos-init test. You need to forcibly set `postBootCommands = "";` in the test. qemu-vm injects a postBootCommand into every test closure.
