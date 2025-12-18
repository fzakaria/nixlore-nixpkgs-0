From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: Cannot connect to Internet properly
Date: Thu, 18 Dec 2025 13:51:45 +0000
Message-ID: <471899.c3670388574@nixpkgs.nixlore.dev>
In-Reply-To: <471899@nixpkgs.nixlore.dev>
References: <471899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471899#issuecomment-3670388574
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried ```strace -f -e trace=network,open,openat -o ~/wps.log wps 2>&1```
as well as ```strace -f -e trace=network,open,openat -o ~/wps-steam-run.log steam-run wps 2>&1```
(both trying to open the Lingxi AI assistant page)
Sorry that I'm no expert at strace and the log looks a bit gigantic
[wps.log](https://github.com/user-attachments/files/24236875/wps.log)

[wps-steam-run.log](https://github.com/user-attachments/files/24236891/wps-steam-run.log)
