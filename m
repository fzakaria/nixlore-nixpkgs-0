From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix pname misuse in urls
Date: Sat, 31 Jan 2026 17:31:58 +0000
Message-ID: <483962.c3828879696@nixpkgs.nixlore.dev>
In-Reply-To: <483962@nixpkgs.nixlore.dev>
References: <483962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483962#issuecomment-3828879696
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification FAILED

- PR: #483962
- Attribute: `various`
- System: `x86_64-linux`

### Step 1: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.D68Nby/.tmpS1D7Yd/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).various' (+ --rebuild if cached)`
- **Status**: Exit Code: 1

Package Build Logs
```
error: attribute 'various' missing
       at «string»:1:114:
            1| (import /tmp/nix-shell.D68Nby/.tmpS1D7Yd/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).various
             |                                                                                                                  ^

```
