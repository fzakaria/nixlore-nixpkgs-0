From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart_0_16: segfaults since last staging merge
Date: Fri, 24 Jul 2026 18:15:23 +0000
Message-ID: <545218.c5073054325@nixpkgs.nixlore.dev>
In-Reply-To: <545218@nixpkgs.nixlore.dev>
References: <545218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545218#issuecomment-5073054325
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able reproduce this using very similar system:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260720.421eebf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/q1xsswrh8rfy39561x8hc3anfrbxzwvl-source`

```
# /root/config.json
{"@type":"RocksDb","path":"/root/stalwart/"}
```

Then:

```
[root@...:~/nixpkgs]# STALWART_RECOVERY_ADMIN=admin:admin result/bin/stalwart -c config.json

```

Then I was able to login via recovery admin credentials at `http://localhost:8080/admin`
