From: "LennyLizowzskiy" <LennyLizowzskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: floorp: unable to use gpu acceleration
Date: Tue, 28 May 2024 20:59:04 +0000
Message-ID: <315443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315443
X-GitHub-Login: LennyLizowzskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Floorp can't detect GPU acceleration while Firefox ESR (on which Floorp is based on) can

### Screenshots
Floorp:
![image](https://github.com/NixOS/nixpkgs/assets/46971551/5ea5be84-b1d3-4d47-92d6-85780a5f3b94)
![image](https://github.com/NixOS/nixpkgs/assets/46971551/80735395-6419-4aea-8cac-fdead41effbb)

Firefox ESR:
![image](https://github.com/NixOS/nixpkgs/assets/46971551/ec1e4bb8-c51e-45e3-b573-f736238768a4)

### Notify maintainers
@christoph-heiss


### Metadata
```console
~ 
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1-zen1, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315443
