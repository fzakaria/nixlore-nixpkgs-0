From: "neovim-btw" <neovim-btw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Fri, 27 Mar 2026 23:34:35 +0000
Message-ID: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250
X-GitHub-Login: neovim-btw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Luxtorpeda](https://github.com/luxtorpeda-dev/luxtorpeda), a Steam Play compatibility tool that runs games using native Linux engines instead of Proton/Wine. Similar to `proton-ge-bin`, it's intended for use with `programs.steam.extraCompatPackages`.                           
                                                                                                                                                                                                                                                                                            
  Supports games like Gothic, Quake, Doom and others that have native engine reimplementations.                                                                                                                                                                                   
                                                                                                                                                                                                                                                                                            
  ## Things done                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                                            
  - Built on platform:                                                                                                                                                                                                                                                                      
    - [x] x86_64-linux                                                                                                                                                                                                                                                                      
    - [ ] aarch64-linux                                                                                                                                                                                                                                                                     
    - [ ] x86_64-darwin                                                                                                                                                                                                                                                                     
    - [ ] aarch64-darwin                                                                                                                                                                                                                                                                    
  - Tested, as applicable:                                                                                                                                                                                                                                                                  
    - [ ] [NixOS tests] in [nixos/tests].                                                                                                                                                                                                                                                   
    - [ ] [Package tests] at `passthru.tests`.                                                                                                                                                                                                                                              
    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.                                                                                                                                                                                                       
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].                                                                                                                                                                                                                        
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.                                                                                                                                                                                                         
  - Nixpkgs Release Notes                                                                                                                                                                                                                                                                   
    - [ ] Package update: when the change is major or breaking.                                                                                                                                                                                                                             
  - NixOS Release Notes                                                                                                                                                                                                                                                                     
    - [ ] Module addition: when adding a new NixOS module.                                                                                                                                                                                                                                  
    - [ ] Module update: when the change is significant.                                                                                                                                                                                                                                    
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504250
base-commit: de8dbfaf15a3974df6e069633f26a8ae7309e4fe
