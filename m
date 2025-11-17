From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slidev: init at 52.6.0
Date: Mon, 17 Nov 2025 10:32:17 +0000
Message-ID: <456233.c3541034865@nixpkgs.nixlore.dev>
In-Reply-To: <456233@nixpkgs.nixlore.dev>
References: <456233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456233#issuecomment-3541034865
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i do right now :) i get an error on template copying:

```
presentations on  main [✘!+?] via  impure (nix-shell-env) took 7s
❯ slidev
✔ Entry file "/home/marv/wip/presentations/slides.md" does not exist, do you want to create it? … yes
node:fs:3085
  binding.copyFile(
          ^

Error: ENOENT: no such file or directory, copyfile '/nix/store/gvc92gmpdkz90b9rgz442r2jlc2f5dyl-slidev-52.6.0/lib/node_modules/@slidev/cli/template.md' -> '/home/marv/wip/presentations/slides.md'
    at Module.copyFileSync (node:fs:3085:11)
    at resolveEntry (file:///nix/store/gvc92gmpdkz90b9rgz442r2jlc2f5dyl-slidev-52.6.0/lib/node_modules/@slidev/cli/dist/resolver-VcRws4SK.js:58:20)
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async resolveOptions (file:///nix/store/gvc92gmpdkz90b9rgz442r2jlc2f5dyl-slidev-52.6.0/lib/node_modules/@slidev/cli/dist/shared-BQQJCtZ8.js:698:16)
    at async initServer (file:///nix/store/gvc92gmpdkz90b9rgz442r2jlc2f5dyl-slidev-52.6.0/lib/node_modules/@slidev/cli/dist/cli.js:119:19) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'copyfile',
  path: '/nix/store/gvc92gmpdkz90b9rgz442r2jlc2f5dyl-slidev-52.6.0/lib/node_modules/@slidev/cli/template.md',
  dest: '/home/marv/wip/presentations/slides.md'
}

Node.js v22.21.1

presentations on  main [✘!+?] via  impure (nix-shell-env) took 3s
```

the template is not in the nix store.
