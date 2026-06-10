From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Wed, 10 Jun 2026 19:39:49 +0000
Message-ID: <530059.c4673790074@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#issuecomment-4673790074
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NovaViper as long as we get `org.so` file, it doesn't matter. I'm not familiar how nix os , but I assume it would not matter.

Cool! Then I think we're good to go! I gave the pr a test with my custom neovim flake and it seems to pick up the grammar
``` 
checkhealth orgmode
==============================================================================
orgmode:                                                                    ✅

Orgmode ~
- ✅ OK Tree-sitter grammar is installed, but not by nvim-orgmode plugin. Any issues or version mismatch will need to be handled manually.
  If you want nvim-orgmode to manage the parser installation (recommended), remove the installed parser at "/nix/store/m6rmnbgjbfyq968iqh1whzyabi0cvi58-mnw-configDir/pack/mnw/start/nvim-treesitter-grammars/parser/org.so" and restart Neovim.
- ✅ OK Setup called
- ✅ OK `org_agenda_files` configured
- ✅ OK `org_default_notes_file` configured
```

@kristijanhusak Can you confirm that this is the normal message that should be displayed for when it detects the grammar (but installed from another source)?
