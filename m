From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: 1.0.6 -> 1.0.10
Date: Tue, 15 Sep 2026 10:50:58 +0000
Message-ID: <554471.c5678972001@nixpkgs.nixlore.dev>
In-Reply-To: <554471@nixpkgs.nixlore.dev>
References: <554471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554471#issuecomment-5678972001
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From release notes:
```
Released GNU libmicrohttpd 1.0.9.
    This is a bugfix release, fixing minor vulnerabilities [...]
Released GNU libmicrohttpd 1.0.8.
    This is a bugfix release, fixing minor security vulnerabilities [...]
Released GNU libmicrohttpd 1.0.7.
    This is a bugfix release, fixing modest security vulnerabilities [...]
```
Reading commit messages, upstream changed their fuzz harness and started reaping some rewards. No CVEs assigned as far as i can tell, but this is still security-relevant. Adding security and backport tags because of that.
