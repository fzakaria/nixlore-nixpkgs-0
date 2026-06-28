From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: add nix-shell update script using nix-update
Date: Sun, 28 Jun 2026 16:27:37 +0000
Message-ID: <536312.c4826701075@nixpkgs.nixlore.dev>
In-Reply-To: <536312@nixpkgs.nixlore.dev>
References: <536312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536312#issuecomment-4826701075
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auto updates weren't happening because there was a draft PR open for an older update: https://github.com/NixOS/nixpkgs/pull/533535. You can see that in the [latest log](https://nixpkgs-update-logs.nix-community.org/zed-editor/2026-06-28.log) from the update bot. I closed that draft PR since it's for a version that is already merged, so that should unblock the updater. I don't think this PR is needed.
