From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nf-test: 0.9.3 -> 0.9.4
Date: Fri, 13 Feb 2026 20:35:42 +0000
Message-ID: <489920.r3799403320@nixpkgs.nixlore.dev>
In-Reply-To: <489920@nixpkgs.nixlore.dev>
References: <489920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489920#pullrequestreview-3799403320
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
       > Error: LinkageError occurred while loading main class com.askimed.nf.test.App
       >        java.lang.UnsupportedClassVersionError: com/askimed/nf/test/App has been compiled by a more recent version of the Java Runtime (class file version 61.0), this version of the Java Runtime only recognizes class file versions up to 55.0
```
Need to switch to a newer version of jre.
