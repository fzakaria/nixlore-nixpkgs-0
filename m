From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Mon, 10 Aug 2026 12:28:42 +0000
Message-ID: <537215.c5240223241@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5240223241
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official APT repository is now at 1.26832.0. I opened minegameYTB/nixpkgs#1 against this PR's head with the bump and the required packaging adaptations.

The main upstream drift is substantive: the Cowork literals changed quoting, and the new static `resources/github-mcp/github-mcp-server` must remain outside `app.asar` with executable permissions. The update also fixes `update.sh` for the wrapped derivation layout. The x86_64 package builds, the updater resolves both architecture hashes and is idempotent, and the GitHub MCP helper executes successfully.

This comment was prepared with assistance from OpenAI Codex (GPT-5); I reviewed it and the linked change before submission.
