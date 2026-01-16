From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: use nodejs_24
Date: Fri, 16 Jan 2026 20:36:51 +0000
Message-ID: <480514.c3761729939@nixpkgs.nixlore.dev>
In-Reply-To: <480514@nixpkgs.nixlore.dev>
References: <480514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480514#issuecomment-3761729939
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ops, my bad. Forgot to update my local nixpkgs.

But same problem:
```

TypeError: Function.prototype.apply was called on undefined, which is a undefined and not a function
    at qo (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:223175)
    at Wo (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:223015)
    at zo (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:223409)
    at $o (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:224571)
    at xu (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:226413)
    at wu (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:227391)
    at Eu (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:227999)
    at Module.<anonymous> (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:295976)
    at n (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:279589)
    at Object.<anonymous> (/nix/store/iddgrhv1fm3hrhnigsd3p5kxwr9kx1ms-math-preview-5.1.1/lib/node_modules/math-preview/math-preview.js:18:20)

Node.js v24.12.0
```
