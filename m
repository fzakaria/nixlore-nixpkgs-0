From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: 1.11.4 -> 1.12.1
Date: Mon, 23 Feb 2026 03:35:02 +0000
Message-ID: <493200.c3942409951@nixpkgs.nixlore.dev>
In-Reply-To: <493200@nixpkgs.nixlore.dev>
References: <493200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493200#issuecomment-3942409951
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, I don't know what you mean by that.

I've copied the changes from nix-vscode (which updated to 1.12.1) and added a fix for .adapter (since .adapter does not have access to codelldb-launcher, the integrated terminal is broken, see https://github.com/nix-community/nix-vscode-extensions/issues/179).
