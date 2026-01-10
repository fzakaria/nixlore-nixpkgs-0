From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 6.0-alpha.3 -> 6.0-alpha.4
Date: Sat, 10 Jan 2026 12:18:11 +0000
Message-ID: <477819.c3732541920@nixpkgs.nixlore.dev>
In-Reply-To: <477819@nixpkgs.nixlore.dev>
References: <477819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477819#issuecomment-3732541920
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting jabref from the nixpkgs-review environment fails with:

```
Error occurred during initialization of boot layer
java.lang.module.FindException: Module jdk.httpserver not found, required by org.glassfish.jersey.core.server
```
