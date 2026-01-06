From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Several vscode extensions missing architecture-specific handling
Date: Tue, 06 Jan 2026 06:43:41 +0000
Message-ID: <477368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477368
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extensions may be architecture-related, but they are not being handled correctly.

- [ ] vscode-extensions.anthropic.claude-code #477331
- [ ] vscode-extensions.arjun.swagger-viewer  `share/vscode/extensions/Arjun.swagger-viewer/node_modules/utf-8-validate/prebuilds`
- [ ] vscode-extensions.ban.spellright `share/vscode/extensions/ban.spellright/lib/bin` @jackyliu16
- [ ] vscode-extensions.elijah-potter.harper `share/vscode/extensions/elijah-potter.harper/bin` @MasterEvarior
- [ ] vscode-extensions.ionide.ionide-fsharp `share/vscode/extensions/Ionide.Ionide-fsharp/bin/libe_sqlite3.so` @ratsclub
- [ ] vscode-extensions.joshmu.periscope `share/vscode/extensions/joshmu.periscope/node_modules/@vscode/ripgrep/bin/rg` @smissingham
- [ ] vscode-extensions.marp-team.marp-vscode `share/vscode/extensions/marp-team.marp-vscode/node_modules/bare-fs/prebuilds`
- [ ] vscode-extensions.ms-python.debugpy `share/vscode/extensions/ms-python.debugpy/bundled/libs/debugpy/_vendored/pydevd/pydevd_attach_to_process/attach_linux_amd64.so` @carlthome
- [ ] vscode-extensions.ms-toolsai.jupyter `share/vscode/extensions/ms-toolsai.jupyter/dist/node_modules/zeromqold/prebuilds/` @jraygauthier
- [ ] vscode-extensions.pythagoratechnologies.gpt-pilot-vs-code `share/vscode/extensions/PythagoraTechnologies.gpt-pilot-vs-code/node_modules/bare-fs/prebuilds`
- [ ] vscode-extensions.sas.sas-lsp `share/vscode/extensions/SAS.sas-lsp/cpufeatures-TOS3LNLA.node` `share/vscode/extensions/SAS.sas-lsp/sshcrypto-6HMNVEUV.node` @scraptux
- [ ] vscode-extensions.sonarsource.sonarlint-vscode `share/vscode/extensions/sonarsource.sonarlint-vscode/omnisharp/net6/OmniSharp`
- [ ] vscode-extensions.tailscale.vscode-tailscale `share/vscode/extensions/tailscale.vscode-tailscale/bin`
- [ ] vscode-extensions.tboby.cwtools-vscode `share/vscode/extensions/tboby.cwtools-vscode/bin/server/` @TheRobot2105
- [ ] vscode-extensions.teros-technology.teroshdl `share/vscode/extensions/teros-technology.teroshdl/out/colibri/formatter/bin/svistyle/istyle-linux` `share/vscode/extensions/teros-technology.teroshdl/resources/bin/ctags/universal-ctags-linux` `share/vscode/extensions/teros-technology.teroshdl/server/vhdl_ls/0.84.0/vhdl_ls-x86_64-unknown-linux-musl/bin/vhdl_ls` @lheintzmann1
- [ ] vscode-extensions.wgsl-analyzer.wgsl-analyzer `share/vscode/extensions/wgsl-analyzer.wgsl-analyzer/server/wgsl-analyzer` @timon-schelling
- [ ] vscode-extensions.yy0931.vscode-sqlite3-editor `share/vscode/extensions/yy0931.vscode-sqlite3-editor/bin` @ch4og

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477368
