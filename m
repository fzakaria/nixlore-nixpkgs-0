From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: 2.2.0.002 -> 2.3.1.001
Date: Mon, 15 Jun 2026 21:10:19 +0000
Message-ID: <528967.c4712469785@nixpkgs.nixlore.dev>
In-Reply-To: <528967@nixpkgs.nixlore.dev>
References: <528967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528967#issuecomment-4712469785
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, works for me...

```
% NIXPKGS_ALLOW_UNFREE=1 nom-build -A labelife-label-printer.src --check
Label_Printer_Driver_Linux.zip> checking outputs of '/nix/store/w7yvzw3d1bcsi0jp9b1ki7pv9hsjnld0-Label_Printer_Driver_Linux.zip.drv'
Label_Printer_Driver_Linux.zip> structuredAttrs is enabled
Label_Printer_Driver_Linux.zip>
Label_Printer_Driver_Linux.zip> trying https://web.archive.org/web/20260607010653/https://oss.qu-in.ltd/Labelife/Label_Printer_Driver_Linux.zip
Label_Printer_Driver_Linux.zip>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
Label_Printer_Driver_Linux.zip>                                  Dload  Upload  Total   Spent   Left   Speed
Label_Printer_Driver_Linux.zip> 100  4.11M 100  4.11M   0      0  1.29M      0   00:03   00:03          1.40M
┏━ Dependency Graph:
┃ ✔ Label_Printer_Driver_Linux.zip ⏱ 3s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 17:09:24 after 5s
/nix/store/cp93bjksk0rm9wym4wki78say56imypk-Label_Printer_Driver_Linux.zip
```
