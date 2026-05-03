From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Sun, 03 May 2026 18:05:04 +0000
Message-ID: <510691.c4366816556@nixpkgs.nixlore.dev>
In-Reply-To: <510691@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#issuecomment-4366816556
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merging because on master I hit

```
       >    Compiling codex-state v0.0.0 (https://github.com/zed-industries/codex?branch=acp#c34b30a3)
       >    Compiling codex-rmcp-client v0.0.0 (https://github.com/zed-industries/codex?branch=acp#c34b30a3)
       > error: couldn't read `/build/codex-acp-0.9.4-vendor/source-git-0/codex-core-0.0.0/src/tools/js_repl/../../../../node-version.txt`: No such file or directory (os error 2)
       >   --> /build/codex-acp-0.9.4-vendor/source-git-0/codex-core-0.0.0/src/tools/js_repl/mod.rs:43:40
       >    |
       > 43 | const JS_REPL_MIN_NODE_VERSION: &str = include_str!("../../../../node-version.txt");
       >    |                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >    |
       > help: there is a file with the same name in a different directory
       >    |
       > 43 | const JS_REPL_MIN_NODE_VERSION: &str = include_str!("../../../../../node-version.txt");
       >    |                                                                  +++
       >
       > error: could not compile `codex-core` (lib) due to 1 previous error
       
```

while htis builds fine
