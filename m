From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 07:38:51 +0000
Message-ID: <470517.c3701637974@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3701637974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


That's the package lock:
```
  "node_modules/string-width-cjs": {
    "name": "string-width",  // <-- Real package name
    "resolved": "https://registry.npmjs.org/string-width/-/string-width-4.2.3.tgz"
  }
```
string-width-cjs is an npm alias - the key says string-width-cjs but it actually resolves to string-width
