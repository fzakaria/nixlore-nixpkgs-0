From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 17 Jul 2026 10:59:24 +0000
Message-ID: <540436.c5002476481@nixpkgs.nixlore.dev>
In-Reply-To: <540436@nixpkgs.nixlore.dev>
References: <540436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540436#issuecomment-5002476481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- With this, nix thinks it's 1.10.0 but the log has lines like
  ```
  Successfully built pdfding-1.9.0-py3-none-any.whl
  ```
- After django update it moreover fails with
  ```
    - django==5.2.15 not satisfied by version 5.2.16
  ```
  
_I'm just passing by and noticed this, and I thought the participants here would be interested._
