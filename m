From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] antigravity-cli: fix binary name
Date: Mon, 25 May 2026 16:01:27 +0000
Message-ID: <524076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524076
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

antigravity-cli called the mainProgram differently than what the upstream project expects

```
> exit                                                                                                                                                                                                     
                                                                                                                                                                                                           
  I understand. Whenever you are ready to continue or start a new task, feel free to reach out. Have a great day!                                                                                          
⡿ Generating...                                                                                                                                                                                                                                                                                                                                                                                 
Resume: agy --conversation=d5d36a32-d82d-4993-bea2-a948b596569e (or -c)                                                                                                                                    
                                                                              
                                         
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524076
base-commit: 9c1989d44a98a7d3290aed67092a7c5b9758ed00
