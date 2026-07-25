From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 25 Jul 2026 05:41:12 +0000
Message-ID: <518860.c5077164335@nixpkgs.nixlore.dev>
In-Reply-To: <518860@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#issuecomment-5077164335
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after this commit it stopped building

```
ERROR Failed to complete requested operation - Last 1 lines of logs:                                                                                                                  
ERROR  failure) Child process exited with error code: 1                                                                                                                               
ERROR Failed to evaluate nixx1 - Last 20 lines of logs:                                                                                                                               
ERROR   stderr)          at /nix/store/yv79v7sqfzsxskqhqrdagnr71ivgq69m-nixpkgs-with-prs/lib/modules.nix:711:5:                                                                       
ERROR   stderr)           710|     key: f:                                                                                                                                            
ERROR   stderr)           711|     args@{ config, ... }:                                                                                                                              
ERROR   stderr)              |     ^                                                                                                                                                  
ERROR   stderr)           712|     let                                                                                                                                                
ERROR   stderr)                                                                                                                                                                       
ERROR   stderr)        … from call site                                                                                                                                               
ERROR   stderr)          at /nix/store/yv79v7sqfzsxskqhqrdagnr71ivgq69m-nixpkgs-with-prs/lib/modules.nix:741:5:                                                                       
ERROR   stderr)           740|     in                                                                                                                                                 
ERROR   stderr)           741|     f (args // extraArgs);                                                                                                                             
ERROR   stderr)              |     ^                                                                                                                                                  
ERROR   stderr)           742|                                                                                                                                                        
ERROR   stderr)                                                                                                                                                                       
ERROR   stderr)        error: function 'anonymous lambda' called with unexpected argument 'config'                                                                                    
ERROR   stderr)        at /nix/store/yv79v7sqfzsxskqhqrdagnr71ivgq69m-nixpkgs-with-prs/nixos/modules/system/service/systemd/service.nix:4:1:                                          
ERROR   stderr)             3| # This makes service modules self-contained, allowing mixing of Nixpkgs versions.                                                                      
ERROR   stderr)             4| { pkgs }:                                                                                                                                              
ERROR   stderr)              | ^                                                                                                                                                      
ERROR   stderr)             5|                                   
```
