From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: version 49.1 unable to start
Date: Sat, 29 Nov 2025 20:21:47 +0000
Message-ID: <463561.c3591916213@nixpkgs.nixlore.dev>
In-Reply-To: <463561@nixpkgs.nixlore.dev>
References: <463561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463561#issuecomment-3591916213
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, unsurprisingly, here's the entirety of `/nix/store/n58cpg85qjzr17ryp9ia8b1k233fzihh-unit-script-display-manager-start/bin/display-manager-start`:

```bash
#!/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash
set -e

exec /nix/store/5h2y1k3yswnz6msr3nbh516hlw2wr893-gdm-48.0/bin/gdm
```
