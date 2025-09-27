From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: fix nix/store path warning
Date: Sat, 27 Sep 2025 08:19:10 +0000
Message-ID: <446526.c3341395008@nixpkgs.nixlore.dev>
In-Reply-To: <446526@nixpkgs.nixlore.dev>
References: <446526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446526#issuecomment-3341395008
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ ./results/exploitdb-x86_64-linux/bin/searchsploit -x 12345
  Exploit: phpGreetCards 3.7 - Cross-Site Scripting
      URL: https://www.exploit-db.com/exploits/12345
     Path: /nix/store/nfqvyxsv0i4ifvj4fmglxx3liv37s9ss-exploitdb-2025-09-18/share/exploitdb/exploits/php/webapps/12345.txt
    Codes: CVE-2008-6848, OSVDB-50989
 Verified: True
File Type: ASCII text
```
