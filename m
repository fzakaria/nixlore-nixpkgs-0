From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sat, 09 Aug 2025 01:47:13 +0000
Message-ID: <432035.c3169632967@nixpkgs.nixlore.dev>
In-Reply-To: <432035@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#issuecomment-3169632967
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hashes look now look good, but the `autoPatchelfHook` doesn't seem happy

```
       > searching for dependencies of /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       >     libstdc++.so.6 -> not found!
       >     libgcc_s.so.1 -> not found!
       > searching for dependencies of /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/build/node_sqlite3.node
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/ilfzgsmjvvbc5ilz4zn8jh358h44qgh6-cursor-agent-2025.08.08-f57cb59/share/cursor-agent/node
       > auto-patchelf failed to find all the required dependencies.
```
