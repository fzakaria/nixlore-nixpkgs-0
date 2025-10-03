From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_hol_k.14_=E2=86=92_t.2?=
Date: Fri, 03 Oct 2025 11:22:47 +0000
Message-ID: <447875.c3365323387@nixpkgs.nixlore.dev>
In-Reply-To: <447875@nixpkgs.nixlore.dev>
References: <447875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447875#issuecomment-3365323387
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some testing, I found out that one of the substitutes may be causing issue, namely:
```
    substituteInPlace tools/Holmake/Holmake_types.sml \
      --replace "\"/bin/" "\"" \
```
Which made the should-be trindemossen-2/bin/linkToSigobj to trindemossen-2linkToSigobj
I'm going to investigate more on this issue.
