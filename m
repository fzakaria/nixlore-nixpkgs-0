From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Mon, 22 Jun 2026 17:56:13 +0000
Message-ID: <533961.r4546740463@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#pullrequestreview-4546740463
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change fixes the compilation for me.
I18n is broken, but I suspect this is not related this change:
```
$ /nix/store/dln78cvs4ggz503hg9adxf6gjj10gb4f-qelectrotech-0.100/bin/qelectrotech 2>&1  | grep lang
failed to load qet_en "/usr/local/share/qelectrotech/lang/" ( /build/source/sources/qetapp.cpp 239 setLanguage )
19:54:29.905 Info:  OS System language: "en_US" 
19:54:29.905 Info:  System language defined in QET configuration: "de" 
19:54:29.905 Info:  language Path: "/usr/local/share/qelectrotech/lang/" 
```

Reviewed-by: yvesf <yvesf@users.noreply.github.com>
