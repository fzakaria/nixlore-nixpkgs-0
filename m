From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: fix download by adding User-Agent header
Date: Thu, 30 Jul 2026 12:25:09 +0000
Message-ID: <542506.c5130774326@nixpkgs.nixlore.dev>
In-Reply-To: <542506@nixpkgs.nixlore.dev>
References: <542506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542506#issuecomment-5130774326
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at uni i get
```
app-store-files.uniontech.com. 60 IN    CNAME   app-store-files.uniontech.com.ucnaming.net.
app-store-files.uniontech.com.ucnaming.net. 300 IN CNAME uc-jw.ucloud.com.cn.ucnaming.com.
uc-jw.ucloud.com.cn.ucnaming.com. 1800 IN CNAME ucloud-hw.v.ucnaming.com.
ucloud-hw.v.ucnaming.com. 118   IN      A       154.85.94.17
ucloud-hw.v.ucnaming.com. 118   IN      A       154.85.94.18
ucloud-hw.v.ucnaming.com. 118   IN      A       154.85.94.16
```

at home i get
```
app-store-files.uniontech.com. 60 IN    CNAME   app-store-files.uniontech.com.ucnaming.net.
app-store-files.uniontech.com.ucnaming.net. 300 IN CNAME uc-jw.ucloud.com.cn.ucnaming.com.
uc-jw.ucloud.com.cn.ucnaming.com. 1800 IN CNAME ucloud-hw.v.ucnaming.com.
ucloud-hw.v.ucnaming.com. 118   IN      A       82.27.188.15
ucloud-hw.v.ucnaming.com. 118   IN      A       154.85.94.13
ucloud-hw.v.ucnaming.com. 118   IN      A       154.85.94.11
ucloud-hw.v.ucnaming.com. 118   IN      A       154.85.94.12
ucloud-hw.v.ucnaming.com. 118   IN      A       82.27.188.12
```

I'll test nixpkgs-review on one of the builders i have at home
