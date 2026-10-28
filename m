From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Wed, 28 Oct 2026 14:14:16 +0000
Message-ID: <563759.c6471342983@nixpkgs.nixlore.dev>
In-Reply-To: <563759@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#issuecomment-6471342983
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add the skills from zotero-mcp to opencode, since the skills directory gets shipped with the project:
```
programs.opencode.skills.zotero-cli = pkgs.zotero-mcp/lib/python/${pkgs.python3.pythonVersion}/site-packages/zotero_mcp/skills/zotero-cli
```
(see my config here: https://github.com/axodentally/nixodentally/blob/main/modules/programs/ai/mcp-servers/zotero-mcp.nix)
