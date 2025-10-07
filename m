From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.45
Date: Tue, 07 Oct 2025 16:13:19 +0000
Message-ID: <446921.c3377601959@nixpkgs.nixlore.dev>
In-Reply-To: <446921@nixpkgs.nixlore.dev>
References: <446921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446921#issuecomment-3377601959
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error:

```
cursor
Could not start dynamically linked executable: /home/pleb/.local/share/cursor-agent/versions/2025.10.02-bd871ac/node
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

and resolved it by enabling nix-ld:

```
programs.nix-ld.enable = true;
```
