From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_google-cloud-sdk_537.0.0_=E2=86=92_548.0.0?=
Date: Wed, 03 Dec 2025 10:47:05 +0000
Message-ID: <467438.c3606229550@nixpkgs.nixlore.dev>
In-Reply-To: <467438@nixpkgs.nixlore.dev>
References: <467438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467438#issuecomment-3606229550
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tweak the script shell localy and did this PR:

https://github.com/NixOS/nixpkgs/pull/467440

My tweak was as dumb as:

```
export UPDATE_NIX_OLD_VERSION="548.0.0"
VERSION="curl[...]"
```
