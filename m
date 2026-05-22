From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fuse-python depends on fuse2
Date: Fri, 22 May 2026 11:08:55 +0000
Message-ID: <522986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522986
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fuse-python` depends on fuse (fuse2), which is being dropped in https://github.com/NixOS/nixpkgs/pull/521536. 

cc @PsyanticY 

 Does this package have many consumers? `rg python313Packages.fuse` gives me no results, but that could be because people use `with python313Pacakges;` syntax. There is an issue upstream: https://github.com/libfuse/python-fuse/issues/100. Could you check for me whether it can be updated to depend on something else, or whether you're okay with dropping it?

Thank you :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522986
