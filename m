From: "wadsaek" <wadsaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugins.octo-nvim
Date: Fri, 10 Oct 2025 14:02:46 +0000
Message-ID: <450686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450686
X-GitHub-Login: wadsaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

while on an aarch64-linux machine:
`nix build nixpkgs#vimPlugins.octo-nvim`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qhhzy91vz5v9mhbz6xrf2sxip9vxw4sh-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
no Makefile or custom checkPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Executing vimPluginGenTags
Building help tags
Finished executing vimPluginGenTags
shrinking RPATHs of ELF executables and libraries in /nix/store/2nm4qhb40znwm6x3j31mmq70wnmvrj11-vimplugin-octo.nvim-2025-09-26
checking for references to /data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/ in /nix/store/2nm4qhb40znwm6x3j31mmq70wnmvrj11-vimplugin-octo.nvim-2025-09-26...
patching script interpreter paths in /nix/store/2nm4qhb40znwm6x3j31mmq70wnmvrj11-vimplugin-octo.nvim-2025-09-26
Running phase: vimCommandCheckHook
@nix { "action": "setPhase", "phase": "vimCommandCheckHook" }
Executing vimCommandCheckHook
Running phase: neovimRequireCheckHook
@nix { "action": "setPhase", "phase": "neovimRequireCheckHook" }
Executing neovimRequireCheckHook
nvimRequireCheck is empty; entering discovery mode
Running module discovery in source directory...
lua/octo/autocmds.lua
lua/octo/commands.lua
lua/octo/completion/init.lua
lua/octo/completion/search.lua
lua/octo/config.lua
lua/octo/constants.lua
lua/octo/date.lua
lua/octo/discussions.lua
lua/octo/folds.lua
lua/octo/gh/fragments.lua
lua/octo/gh/graphql.lua
lua/octo/gh/init.lua
lua/octo/gh/mutations.lua
lua/octo/gh/queries.lua
lua/octo/init.lua
lua/octo/log.lua
lua/octo/mappings.lua
lua/octo/model/body-metadata.lua
lua/octo/model/comment-metadata.lua
lua/octo/model/octo-buffer.lua
lua/octo/model/pull-request.lua
lua/octo/model/thread-metadata.lua
lua/octo/model/title-metadata.lua
lua/octo/navigation.lua
lua/octo/notifications.lua
lua/octo/picker.lua
lua/octo/pickers/fzf-lua/entry_maker.lua
lua/octo/pickers/fzf-lua/log.lua
lua/octo/pickers/fzf-lua/pickers/actions.lua
lua/octo/pickers/fzf-lua/pickers/assigned_labels.lua
lua/octo/pickers/fzf-lua/pickers/assignees.lua
lua/octo/pickers/fzf-lua/pickers/changed_files.lua
lua/octo/pickers/fzf-lua/pickers/commits.lua
lua/octo/pickers/fzf-lua/pickers/fzf_actions.lua
lua/octo/pickers/fzf-lua/pickers/gists.lua
lua/octo/pickers/fzf-lua/pickers/issue_templates.lua
lua/octo/pickers/fzf-lua/pickers/issues.lua
lua/octo/pickers/fzf-lua/pickers/labels.lua
lua/octo/pickers/fzf-lua/pickers/notifications.lua
lua/octo/pickers/fzf-lua/pickers/pending_threads.lua
lua/octo/pickers/fzf-lua/pickers/project_cards.lua
lua/octo/pickers/fzf-lua/pickers/project_cards_v2.lua
lua/octo/pickers/fzf-lua/pickers/project_columns.lua
lua/octo/pickers/fzf-lua/pickers/project_columns_v2.lua
lua/octo/pickers/fzf-lua/pickers/prs.lua
lua/octo/pickers/fzf-lua/pickers/repos.lua
lua/octo/pickers/fzf-lua/pickers/review_commits.lua
lua/octo/pickers/fzf-lua/pickers/search.lua
lua/octo/pickers/fzf-lua/pickers/users.lua
lua/octo/pickers/fzf-lua/pickers/utils.lua
lua/octo/pickers/fzf-lua/previewers.lua
lua/octo/pickers/fzf-lua/provider.lua
lua/octo/pickers/snacks/provider.lua
lua/octo/pickers/telescope/entry_maker.lua
lua/octo/pickers/telescope/previewers.lua
lua/octo/pickers/telescope/provider.lua
lua/octo/pickers/vim-clap/provider.lua
lua/octo/release.lua
lua/octo/reviews/file-entry.lua
lua/octo/reviews/file-panel.lua
lua/octo/reviews/init.lua
lua/octo/reviews/layout.lua
lua/octo/reviews/renderer.lua
lua/octo/reviews/rev.lua
lua/octo/reviews/thread-panel.lua
lua/octo/reviews/thread.lua
lua/octo/ui/bubbles.lua
lua/octo/ui/colors.lua
lua/octo/ui/signs.lua
lua/octo/ui/statuscolumn.lua
lua/octo/ui/window.lua
lua/octo/ui/writers.lua
lua/octo/utils.lua
lua/octo/workflow_runs.lua
Discovered modules: octo.autocmds octo.commands octo.completion.init octo.completion.search octo.config octo.constants octo.date octo.discussions octo.folds octo.gh.fragments octo.gh.graphql octo.gh.init octo.gh.mutations octo.gh.queries octo octo.log octo.mappings octo.model.body-metadata octo.model.comment-metadata octo.model.octo-buffer octo.model.pull-request octo.model.thread-metadata octo.model.title-metadata octo.navigation octo.notifications octo.picker octo.pickers.fzf-lua.entry_maker octo.pickers.fzf-lua.log octo.pickers.fzf-lua.pickers.actions octo.pickers.fzf-lua.pickers.assigned_labels octo.pickers.fzf-lua.pickers.assignees octo.pickers.fzf-lua.pickers.changed_files octo.pickers.fzf-lua.pickers.commits octo.pickers.fzf-lua.pickers.fzf_actions octo.pickers.fzf-lua.pickers.gists octo.pickers.fzf-lua.pickers.issue_templates octo.pickers.fzf-lua.pickers.issues octo.pickers.fzf-lua.pickers.labels octo.pickers.fzf-lua.pickers.notifications octo.pickers.fzf-lua.pickers.pending_threads octo.pickers.fzf-lua.pickers.project_cards octo.pickers.fzf-lua.pickers.project_cards_v2 octo.pickers.fzf-lua.pickers.project_columns octo.pickers.fzf-lua.pickers.project_columns_v2 octo.pickers.fzf-lua.pickers.prs octo.pickers.fzf-lua.pickers.repos octo.pickers.fzf-lua.pickers.review_commits octo.pickers.fzf-lua.pickers.search octo.pickers.fzf-lua.pickers.users octo.pickers.fzf-lua.pickers.utils octo.pickers.fzf-lua.previewers octo.pickers.fzf-lua.provider octo.pickers.snacks.provider octo.pickers.telescope.entry_maker octo.pickers.telescope.previewers octo.pickers.telescope.provider octo.pickers.vim-clap.provider octo.release octo.reviews.file-entry octo.reviews.file-panel octo.reviews.init octo.reviews.layout octo.reviews.renderer octo.reviews.rev octo.reviews.thread-panel octo.reviews.thread octo.ui.bubbles octo.ui.colors octo.ui.signs octo.ui.statuscolumn octo.ui.window octo.ui.writers octo.utils octo.workflow_runs
Starting require checks
Attempting to require module: octo.autocmds
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.autocmds
Attempting to require module: octo.commands
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.commands
Attempting to require module: octo.completion.init
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.completion.init
Attempting to require module: octo.completion.search
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.completion.search
Attempting to require module: octo.config
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.config
Attempting to require module: octo.constants
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.constants
Attempting to require module: octo.date
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.date
Attempting to require module: octo.discussions
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.discussions
Attempting to require module: octo.folds
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.folds
Attempting to require module: octo.gh.fragments
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.gh.fragments
Attempting to require module: octo.gh.graphql
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.gh.graphql
Attempting to require module: octo.gh.init
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.gh.init
Attempting to require module: octo.gh.mutations
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.gh.mutations
Attempting to require module: octo.gh.queries
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.gh.queries
Attempting to require module: octo
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo
Attempting to require module: octo.log
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.log
Attempting to require module: octo.mappings
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.mappings
Attempting to require module: octo.model.body-metadata
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.model.body-metadata
Attempting to require module: octo.model.comment-metadata
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.model.comment-metadata
Attempting to require module: octo.model.octo-buffer
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.model.octo-buffer
Attempting to require module: octo.model.pull-request
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.model.pull-request
Attempting to require module: octo.model.thread-metadata
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.model.thread-metadata
Attempting to require module: octo.model.title-metadata
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.model.title-metadata
Attempting to require module: octo.navigation
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.navigation
Attempting to require module: octo.notifications
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.notifications
Attempting to require module: octo.picker
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.picker
Attempting to require module: octo.pickers.fzf-lua.entry_maker
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/MwHyWS) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.entry_maker
Attempting to require module: octo.pickers.fzf-lua.log
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.fzf-lua.log
Attempting to require module: octo.pickers.fzf-lua.pickers.actions
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/yJknIR) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...-2025-09-26/lua/octo/pickers/fzf-lua/pickers/actions.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.actions
Attempting to require module: octo.pickers.fzf-lua.pickers.assigned_labels
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/2VxJBs) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...-26/lua/octo/pickers/fzf-lua/pickers/assigned_labels.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.assigned_labels
Attempting to require module: octo.pickers.fzf-lua.pickers.assignees
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/01Bv3W) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...025-09-26/lua/octo/pickers/fzf-lua/pickers/assignees.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.assignees
Attempting to require module: octo.pickers.fzf-lua.pickers.changed_files
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/dATTq0) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...09-26/lua/octo/pickers/fzf-lua/pickers/changed_files.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.changed_files
Attempting to require module: octo.pickers.fzf-lua.pickers.commits
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/piS2A5) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...-2025-09-26/lua/octo/pickers/fzf-lua/pickers/commits.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.commits
Attempting to require module: octo.pickers.fzf-lua.pickers.fzf_actions
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.fzf-lua.pickers.fzf_actions
Attempting to require module: octo.pickers.fzf-lua.pickers.gists
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/Qr7Utm) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...im-2025-09-26/lua/octo/pickers/fzf-lua/pickers/gists.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.gists
Attempting to require module: octo.pickers.fzf-lua.pickers.issue_templates
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/T7FKta) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...-26/lua/octo/pickers/fzf-lua/pickers/issue_templates.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.issue_templates
Attempting to require module: octo.pickers.fzf-lua.pickers.issues
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/zvBwZn) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...m-2025-09-26/lua/octo/pickers/fzf-lua/pickers/issues.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.issues
Attempting to require module: octo.pickers.fzf-lua.pickers.labels
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/NB6VzA) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...m-2025-09-26/lua/octo/pickers/fzf-lua/pickers/labels.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.labels
Attempting to require module: octo.pickers.fzf-lua.pickers.notifications
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/Mm3MiX) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...09-26/lua/octo/pickers/fzf-lua/pickers/notifications.lua:1: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.notifications
Attempting to require module: octo.pickers.fzf-lua.pickers.pending_threads
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/QOorgT) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...-26/lua/octo/pickers/fzf-lua/pickers/pending_threads.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.pending_threads
Attempting to require module: octo.pickers.fzf-lua.pickers.project_cards
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/0Topzg) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...09-26/lua/octo/pickers/fzf-lua/pickers/project_cards.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.project_cards
Attempting to require module: octo.pickers.fzf-lua.pickers.project_cards_v2
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/6jc26u) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...26/lua/octo/pickers/fzf-lua/pickers/project_cards_v2.lua:1: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.project_cards_v2
Attempting to require module: octo.pickers.fzf-lua.pickers.project_columns
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/FrupFP) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...-26/lua/octo/pickers/fzf-lua/pickers/project_columns.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.project_columns
Attempting to require module: octo.pickers.fzf-lua.pickers.project_columns_v2
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/Z4bNqT) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        .../lua/octo/pickers/fzf-lua/pickers/project_columns_v2.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.project_columns_v2
Attempting to require module: octo.pickers.fzf-lua.pickers.prs
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/V0RYHe) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/pickers/prs.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.prs
Attempting to require module: octo.pickers.fzf-lua.pickers.repos
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/5Q0VTC) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...im-2025-09-26/lua/octo/pickers/fzf-lua/pickers/repos.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.repos
Attempting to require module: octo.pickers.fzf-lua.pickers.review_commits
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/j9c0hs) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...9-26/lua/octo/pickers/fzf-lua/pickers/review_commits.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.review_commits
Attempting to require module: octo.pickers.fzf-lua.pickers.search
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/hcIaD3) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...m-2025-09-26/lua/octo/pickers/fzf-lua/pickers/search.lua:3: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.search
Attempting to require module: octo.pickers.fzf-lua.pickers.users
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/WsxGov) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...im-2025-09-26/lua/octo/pickers/fzf-lua/pickers/users.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.pickers.users
Attempting to require module: octo.pickers.fzf-lua.pickers.utils
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.fzf-lua.pickers.utils
Attempting to require module: octo.pickers.fzf-lua.previewers
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.fzf-lua.previewers
Attempting to require module: octo.pickers.fzf-lua.provider
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: serverstart(): Vim:Failed to start server: address already in use. Please make sure 'XDG_RUNTIME_DIR' (/data/data/com.termux.nix/files/usr/tmp/nix-build-vimplugin-octo.nvim-2025-09-26.drv-0/nvim.nix-on-droid/PEQlbl) is writeable
stack traceback:
        [C]: in function 'error'
        ...-lua-0.0.2246-1-unstable-0.0.2246-1/lua/fzf-lua/init.lua:37: in main chunk
        [C]: in function 'require'
        ...nvim-2025-09-26/lua/octo/pickers/fzf-lua/entry_maker.lua:3: in main chunk
        [C]: in function 'require'
        ...-2025-09-26/lua/octo/pickers/fzf-lua/pickers/actions.lua:2: in main chunk
        [C]: in function 'require'
        ...to.nvim-2025-09-26/lua/octo/pickers/fzf-lua/provider.lua:10: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: octo.pickers.fzf-lua.provider
Attempting to require module: octo.pickers.snacks.provider
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.snacks.provider
Attempting to require module: octo.pickers.telescope.entry_maker
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.telescope.entry_maker
Attempting to require module: octo.pickers.telescope.previewers
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.telescope.previewers
Attempting to require module: octo.pickers.telescope.provider
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.telescope.provider
Attempting to require module: octo.pickers.vim-clap.provider
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.pickers.vim-clap.provider
Attempting to require module: octo.release
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.release
Attempting to require module: octo.reviews.file-entry
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.file-entry
Attempting to require module: octo.reviews.file-panel
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.file-panel
Attempting to require module: octo.reviews.init
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.init
Attempting to require module: octo.reviews.layout
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.layout
Attempting to require module: octo.reviews.renderer
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.renderer
Attempting to require module: octo.reviews.rev
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.rev
Attempting to require module: octo.reviews.thread-panel
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.thread-panel
Attempting to require module: octo.reviews.thread
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.reviews.thread
Attempting to require module: octo.ui.bubbles
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.ui.bubbles
Attempting to require module: octo.ui.colors
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.ui.colors
Attempting to require module: octo.ui.signs
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.ui.signs
Attempting to require module: octo.ui.statuscolumn
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.ui.statuscolumn
Attempting to require module: octo.ui.window
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.ui.window
Attempting to require module: octo.ui.writers
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.ui.writers
Attempting to require module: octo.utils
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.utils
Attempting to require module: octo.workflow_runs
Entering Ex mode.  Type "visual" to go to Normal mode.
:Successfully required module: octo.workflow_runs

======================================================
Require check succeeded for the following modules:
  - octo.autocmds
  - octo.commands
  - octo.completion.init
  - octo.completion.search
  - octo.config
  - octo.constants
  - octo.date
  - octo.discussions
  - octo.folds
  - octo.gh.fragments
  - octo.gh.graphql
  - octo.gh.init
  - octo.gh.mutations
  - octo.gh.queries
  - octo
  - octo.log
  - octo.mappings
  - octo.model.body-metadata
  - octo.model.comment-metadata
  - octo.model.octo-buffer
  - octo.model.pull-request
  - octo.model.thread-metadata
  - octo.model.title-metadata
  - octo.navigation
  - octo.notifications
  - octo.picker
  - octo.pickers.fzf-lua.log
  - octo.pickers.fzf-lua.pickers.fzf_actions
  - octo.pickers.fzf-lua.pickers.utils
  - octo.pickers.fzf-lua.previewers
  - octo.pickers.snacks.provider
  - octo.pickers.telescope.entry_maker
  - octo.pickers.telescope.previewers
  - octo.pickers.telescope.provider
  - octo.pickers.vim-clap.provider
  - octo.release
  - octo.reviews.file-entry
  - octo.reviews.file-panel
  - octo.reviews.init
  - octo.reviews.layout
  - octo.reviews.renderer
  - octo.reviews.rev
  - octo.reviews.thread-panel
  - octo.reviews.thread
  - octo.ui.bubbles
  - octo.ui.colors
  - octo.ui.signs
  - octo.ui.statuscolumn
  - octo.ui.window
  - octo.ui.writers
  - octo.utils
  - octo.workflow_runs
All lua modules were checked.

Require check failed for the following modules:
  - octo.pickers.fzf-lua.entry_maker
  - octo.pickers.fzf-lua.pickers.actions
  - octo.pickers.fzf-lua.pickers.assigned_labels
  - octo.pickers.fzf-lua.pickers.assignees
  - octo.pickers.fzf-lua.pickers.changed_files
  - octo.pickers.fzf-lua.pickers.commits
  - octo.pickers.fzf-lua.pickers.gists
  - octo.pickers.fzf-lua.pickers.issue_templates
  - octo.pickers.fzf-lua.pickers.issues
  - octo.pickers.fzf-lua.pickers.labels
  - octo.pickers.fzf-lua.pickers.notifications
  - octo.pickers.fzf-lua.pickers.pending_threads
  - octo.pickers.fzf-lua.pickers.project_cards
  - octo.pickers.fzf-lua.pickers.project_cards_v2
  - octo.pickers.fzf-lua.pickers.project_columns
  - octo.pickers.fzf-lua.pickers.project_columns_v2
  - octo.pickers.fzf-lua.pickers.prs
  - octo.pickers.fzf-lua.pickers.repos
  - octo.pickers.fzf-lua.pickers.review_commits
  - octo.pickers.fzf-lua.pickers.search
  - octo.pickers.fzf-lua.pickers.users
  - octo.pickers.fzf-lua.provider

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================
```

### Additional context

I can't see whether hydra can or cannot build this package because i'm receiving status code 500 when querying for it (NixOS/hydra#1529). also, i am using the nix-on-droid project to get this result, so this might an issue on their end

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.178-android13-8-00009-g18a89f1307e2-ab13471816`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `not found`


### Notify maintainers

No maintainers for this package

---

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450686
