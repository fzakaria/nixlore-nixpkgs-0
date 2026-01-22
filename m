From: "sstarcher" <sstarcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] helmfile: 1.1.9 -> 1.2.3
Date: Thu, 22 Jan 2026 15:35:53 +0000
Message-ID: <482717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482717
X-GitHub-Login: sstarcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ## Description                                                                                                                                                                       
                                                                                                                                                                                       
  Updated helmfile from version 1.1.9 to 1.2.3. This update includes:                                                                                                                  
                                                                                                                                                                                       
  **Key changes:**                                                                                                                                                                     
  - Added Helm 4 support while maintaining Helm 3 compatibility (v1.2.0)                                                                                                               
  - Improved performance with helmfile.d rendering (v1.2.0)                                                                                                                            
  - Implemented caching for pulling OCI charts (v1.2.0)                                                                                                                                
  - Added print-env command (v1.2.2)                                                                                                                                                   
  - Fixed critical issues with environment merging, kubeVersion detection, and lookup() with kustomize (v1.2.1)                                                                        
  - Fixed relative file:// chart dependencies to use absolute paths (v1.2.3)                                                                                                           
                                                                                                                                                                                       
  **Changelog:** https://github.com/helmfile/helmfile/releases                                                                                                                         
                                                                                                                                                                                       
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
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].                                                                                                                   
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.                                                                                                    
  - Nixpkgs Release Notes                                                                                                                                                              
    - [ ] Package update: when the change is major or breaking.                                                                                                                        
  - NixOS Release Notes                                                                                                                                                                
    - [ ] Module addition: when adding a new NixOS module.                                                                                                                             
    - [ ] Module update: when the change is significant.                                                                                                                               
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.                                                                                       
                                                                                                                                                                                       
  [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests                                                                                                    
  [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests                                                                                           
  [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage                                                                                                                
                                                                                                                                                                                       
  [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md                                                                                                      
  [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests                                                                                                                  
  [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md                                                                                          
  [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests                                                                                                              
  [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md                                                                                                        
  [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482717
base-commit: c4cfd5f134686f3a8342c15eeb7c92ff2e47f8ef
