From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.vadimcn.vscode-lldb:_1.11.4_?= =?utf-8?q?=E2=86=92_1.12.0?=
Date: Sat, 06 Dec 2025 17:19:23 +0000
Message-ID: <468237.c3620720083@nixpkgs.nixlore.dev>
In-Reply-To: <468237@nixpkgs.nixlore.dev>
References: <468237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468237#issuecomment-3620720083
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I've tested it in the newest version and I don't have any issues with neovim
I used the ff. config
```
      dap.adapters["codelldb"] = {
        type = "executable",
        command = "codelldb",
      }
```
with rustacean

also I've tested it in vscode and that works as well
