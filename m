From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: fails to use systemd-ask-password
Date: Mon, 02 Nov 2026 15:53:51 +0000
Message-ID: <582202.c6581609664@nixpkgs.nixlore.dev>
In-Reply-To: <582202@nixpkgs.nixlore.dev>
References: <582202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582202#issuecomment-6581609664
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix eval --raw .#systemd.outPath
/nix/store/avshcbcrykiffn4vlhmz848ab69wbp9n-systemd-262                                                                                                                                                      

ls -l "$(nix eval --raw .#systemd.outPath)/bin/systemd-ask-password"
.r-xr-xr-x 34k root  1 Jan  1970  /nix/store/avshcbcrykiffn4vlhmz848ab69wbp9n-systemd-262/bin/systemd-ask-password

nix eval --raw .#systemdLibs.outPath
/nix/store/cgzr5afjdbx30j7g44z2h92i8h3828k2-systemd-minimal-libs-262

ls -l "$(nix eval --raw .#systemdLibs.outPath)/bin/systemd-ask-password"
"/nix/store/cgzr5afjdbx30j7g44z2h92i8h3828k2-systemd-minimal-libs-262/bin/systemd-ask-password": No such file or directory (os error 2)
```
