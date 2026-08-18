From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: fix meta.mainProgram
Date: Tue, 18 Aug 2026 09:08:37 +0000
Message-ID: <497821.c5326052734@nixpkgs.nixlore.dev>
In-Reply-To: <497821@nixpkgs.nixlore.dev>
References: <497821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497821#issuecomment-5326052734
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[nix-shell:~/.cache/nixpkgs-review/pr-497821]$ fd . results/ -L -l -tf
lrwxrwxrwx 2 root root  68 jan.   1  1970  results/lycheeslicer-x86_64-linux/bin/lycheeslicer -> /nix/store/w3lxxv63cm8gcqq2qanjicxpwa0ycpc6-lycheeslicer-7.6.6-bwrap
-r--r--r-- 3 root root 257 jan.   1  1970 'results/lycheeslicer-x86_64-linux/share/applications/Lychee Slicer.desktop'

[nix-shell:~/.cache/nixpkgs-review/pr-497821]$ cat 'results/lycheeslicer-x86_64-linux/share/applications/Lychee Slicer.desktop'
[Desktop Entry]
Categories=Graphics
Comment=All-in-one 3D slicer for Resin and Filament
Exec=lycheeslicer
GenericName=Resin Slicer
Keywords=STL;Slicer;Printing
MimeType=model/stl
Name=LycheeSlicer
NoDisplay=false
Terminal=false
Type=Application
Version=1.5
```
