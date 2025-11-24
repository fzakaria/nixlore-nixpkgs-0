From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwarf-fortress-full
Date: Mon, 24 Nov 2025 08:24:38 +0000
Message-ID: <463961.c3569482243@nixpkgs.nixlore.dev>
In-Reply-To: <463961@nixpkgs.nixlore.dev>
References: <463961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463961#issuecomment-3569482243
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Give #464497 a shot, it's working against latest master for me.

```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A dwarf-fortress-full
/nix/store/zs3jb63cnwpnwnkkxhg2ink5bp5p9hsj-dwarf-fortress-full
```
